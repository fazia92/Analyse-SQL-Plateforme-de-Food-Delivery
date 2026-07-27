select * from customers_medium
select * from restaurants
select * from orders_medium
select * from order_items
select * from menu_items

--Afficher uniquement la ville des clients."
select city from customers_medium

--Afficher tous les restaurants triés par note décroissante.’
select * from restaurants
order by rating DESC

--Afficher les commandes dont le montant est supérieur à 30 décroissant.’
select order_id, sum(price)
from order_items
group by order_id
having sum(price) >30
order by sum(price) DESC

--Afficher les commandes passées après le 1er janvier 2024.’
select order_id, order_time 
from orders_medium
where order_time > '2024-01-01'

--Compter le nombre total de clients.’
select count (customer_id) as nombre_client
from customers_medium

--Calculer le montant moyen d'une commande.’
select AVG(total_price) as moyen_price_commande
from (
select order_id, sum(price) as total_price
from order_items
group by order_id) as commandes

--Afficher la commande la plus chère.’
select max(price_total) 
from ( 
select order_id, sum(price) as price_total
from order_items
group by order_id ) as command

--Afficher les villes sans doublons.’
select city 
from customers_medium
group by city

 --Afficher les 5 restaurants les mieux notés.’
select top 5 restaurant_id, rating 
from restaurants
order by rating DESC

--Nombre de clients par ville.’
select city, count(customer_id) as nombre_client
from customers_medium
group by city

--Nombre de commandes par restaurant.’
select restaurant_id, count (order_id) as nombre_commande
from orders_medium 
group by restaurant_id
order by nombre_commande DESC

--Chiffre d'affaires par restaurant.’
select r.restaurant_id, sum (I.Total_Price) as chiffre_affaire
from restaurants r 
inner join orders_medium M
      on r.restaurant_id = M.restaurant_id
inner join order_items I 
      on M.order_id = I.order_id
group by r.restaurant_id

--Panier moyen par restaurant.’
select r.restaurant_id, AVG (I.Total_Price) as chiffre_affaire
from restaurants r 
inner join orders_medium M
      on r.restaurant_id = M.restaurant_id
inner join order_items I 
      on M.order_id = I.order_id
group by r.restaurant_id

--Montant total dépensé par client.’
select C.customer_id,SUM ( I.Total_Price) as depense_customers
from customers_medium C
inner join orders_medium M 
            on C.customer_id = M.customer_id
inner join order_items I
on M.order_id = I.order_id
group by C.customer_id

--Nombre de commandes par mois.’
select 
YEAR(order_time) as année,
Month(order_time) as mois,
count(order_id) as nombre_commande
from orders_medium 
group by YEAR(order_time), MONTH(order_time) 
order by année,mois

--Restaurant ayant reçu le plus de commandes.’
select restaurant_id, count(order_id) as nombre_commande
from orders_medium 
group by restaurant_id
order by nombre_commande DESC

--Ville ayant le plus de clients.’
select city, count(customer_id) as nombre_client
from customers_medium
group by city
order by nombre_client DESC

--Restaurants dont le chiffre d'affaires dépasse 100000.’
select r.restaurant_id, sum (I.Total_Price) as chiffre_affaire
from restaurants r 
inner join orders_medium M
      on r.restaurant_id = M.restaurant_id
inner join order_items I 
      on M.order_id = I.order_id
group by r.restaurant_id
having SUM(I.Total_Price) > 100000

--Afficher chaque commande avec le la ville du client.’
select M.order_id,C.city
from customers_medium C
inner join orders_medium M
on C.customer_id = M.customer_id

--Afficher chaque commande avec le nom du restaurant.’
select M.order_id,R.cuisine
from restaurants R
inner join orders_medium M
on R.restaurant_id = M.restaurant_id
order by order_id ASC

--Afficher la ville du client, la cuisine du restaurant et le montant de chaque commande.’
select	M.order_id,
		R.cuisine, 
		C.city, 
		sum(I.Total_Price) as prix_total
from orders_medium M
inner join order_items I
	on I.order_id = M.order_id
inner join restaurants R
	on  M.restaurant_id = R.restaurant_id
inner join customers_medium C 
	on C.customer_id = M.customer_id
group by 
		M.order_id,
		C.city,
		R.cuisine

--Afficher tous les clients qui n'ont jamais commandé.’
select C.customer_id
from customers_medium C
left join orders_medium M
on C.customer_id = M.customer_id
where M.order_id is NULL

--Afficher les restaurants sans aucune commande.’
select R.restaurant_id
from restaurants R
left join orders_medium M
on R.restaurant_id = M.restaurant_id
where M.order_id is NULL

--Calculer le chiffre d'affaires par plat.’
select I.item_id, SUM(Total_Price) as CA
from order_items I
inner join menu_items H
on I.item_id = H.item_id
group by I.item_id


--Utiliser CASE WHEN pour classer les commandes
		-- Valeur Fixe
select order_id, sum(Total_Price) as CA,
CASE 
	when SUM(Total_Price) between 0 and 200 then 'Petite'
	when sum(Total_Price) between 201 and 400 then 'Moyenne'
	when sum(Total_Price) between 401 and 800 then 'Moyenne'
end as categorie_order 
from order_items
group by order_id

select order_id, sum(Total_Price) as CA 
from order_items
group by order_id
order by CA DESC

		-- % du total
with commande as (
	select order_id, sum(Total_Price) as CA
	from order_items
	group by order_id
)
select	order_id,
		CA,
		CAST ( CA *100.0 / sum(CA) OVER() as decimal(5,2)) as pourcentage_CA,
CASE 
	when CA * 100.0 / sum(CA) OVER() < 0.5 then 'Petite'
	when CA * 100.0 / sum(CA) OVER() < 2  then 'Moyenne'
	else 'Grande'
end as Catégoie 
from commande

--Afficher les clients ayant dépensé plus que la moyenne.
with commande as (
select M.customer_id, sum(Total_Price) as CA 
from orders_medium M
join order_items I
on M.order_id = I.order_id
group by M.customer_id
),
moyenne_CA as (
select	customer_id,
		CA,
		AVG(CA) OVER() as moyenne
from commande 
) 
select * 
from moyenne_CA
where CA > moyenne

--Trouver les restaurants dont le chiffre d'affaires est supérieur à la moyenne.
with commande as (
select M.restaurant_id, sum (I.Total_Price) as CA
from orders_medium M 
join order_items I
on M.order_id = I.order_id
group by M.restaurant_id ),
moyenne_CA as ( 
select restaurant_id, CA, AVG(CA) OVER() as moyenne 
from commande)
select * 
from moyenne_CA
where CA > moyenne


--Trouver le restaurant ayant le meilleur panier moyen.
with commande as (
select M.restaurant_id, sum (I.Total_Price) as CA, COUNT(distinct M.order_id) AS nb_commande
from orders_medium M 
join order_items I
on M.order_id = I.order_id
group by M.restaurant_id )
select top 1 
			restaurant_id,
			CA, 
			CA/nb_commande as panier_moyen
from commande
order by panier_moyen DESC

--Calculer le pourcentage du chiffre d'affaires réalisé par chaque restaurant.
with commande as (
select M.restaurant_id, sum(I.Total_Price) as CA 
from orders_medium M 
join order_items I 
on M.order_id = I.order_id
group by M.restaurant_id)
select restaurant_id, CA, cast(CA*100.00/ sum(CA) over() as decimal(5,2)) as pourcentage
from commande
order by pourcentage DESC

--Afficher les clients ayant commandé dans plus de 3 restaurants différents.
select customer_id, count(distinct restaurant_id) as nombre_restaurant
from orders_medium
group by customer_id
having count(distinct restaurant_id) > 3

--Afficher le mois ayant généré le plus de ventes
select top 1
YEAR (order_time) as année,
MONTH (order_time) as mois,
count (order_id) as nombre_commande
from orders_medium
group by YEAR(order_time), month(order_time)

--Afficher le restaurant le plus populaire dans chaque ville.
select * from restaurants
where rating = (
				select max(rating)
				from restaurants)

--Classer les restaurants par chiffre d'affaires 
with commande as (
select M.restaurant_id,R.city, sum(I.Total_Price) as CA
from orders_medium M
join restaurants R 
on M.restaurant_id = R.restaurant_id
join order_items I 
on M.order_id = I.order_id
group by M.restaurant_id, R.city
)
select restaurant_id, city, CA , RANK () over ( partition by city order by CA DESC ) as rank_position
from commande

--Comparer chaque commande à la précédente 
with 
commande as (
select order_id, sum(Total_Price) as CA
from order_items
group by order_id ),
precedent as  (select *,LAG(CA) over (order by order_id) as CA_precedent  from commande)
select order_id,CA,CA_precedent,format ((CA - CA_precedent)*100.00/ NULLIF(CA_precedent,0),'N2') +'%'   as Variation
from precedent

--Comparer chaque commande à la suivante
with commande as ( 
select order_id, sum(Total_Price) as CA 
from order_items
group by order_id ),
suivant as ( select *, LEAD(CA) over (order by order_id) as CA_suivant from commande)
select *, format ((CA_suivant -CA) *100.00 / NULLIF(CA ,0),'N2') + '%' as variation
from suivant

--Calculer un chiffre d'affaires cumulé par restaurant
select 
		M.restaurant_id, 
		I.Total_Price, 
		sum (I.Total_Price) OVER ( partition by I.order_id ) as cumulé
from orders_medium M
join order_items I
on M.order_id = I.order_id

--Afficher les 3 meilleurs clients de chaque ville.
with commande as (
select  C.customer_id ,C.city,sum(I.Total_Price) as depenses
from customers_medium C
join orders_medium M
on C.customer_id = M.customer_id
join order_items I
on I.order_id = M.order_id
group by C.customer_id,C.city),
classement as ( select *, RANK() over (partition by city order by depenses DESC ) as rang from commande)
select customer_id, city, depenses from classement where rang <= 3