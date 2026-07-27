# 📊 Analyse SQL – Plateforme de Food Delivery

Ce projet propose une série de requêtes SQL Server visant à répondre à des questions business concrètes à partir d'un jeu de données simulant une plateforme de commande de repas en ligne (clients, restaurants, commandes, articles commandés).

## 🗂️ Structure des données

Le dataset repose sur 5 tables :

| Table | Description |
|---|---|
| `customers_medium` | Informations sur les clients (id, ville...) |
| `restaurants` | Informations sur les restaurants (id, note, ville...) |
| `orders_medium` | Commandes passées (id, client, restaurant, date...) |
| `order_items` | Détail des articles par commande (prix, quantité...) |
| `menu_items` | Articles disponibles au menu |

## 🎯 Objectifs de l'analyse

Les requêtes répondent à des questions business regroupées en plusieurs axes :

- **Exploration générale** : villes des clients, restaurants les mieux notés, nombre de clients, montant moyen d'une commande
- **Analyse par restaurant** : chiffre d'affaires, panier moyen, classement par ville, restaurants sans commande
- **Analyse par client** : dépenses totales, clients au-dessus de la moyenne, clients n'ayant jamais commandé, top 3 clients par ville
- **Analyse temporelle** : nombre de commandes par mois, mois le plus performant, évolution commande après commande (LAG/LEAD)
- **Segmentation** : catégorisation des commandes (CASE WHEN), pourcentage du chiffre d'affaires par restaurant
- **Analyse avancée** : classement (RANK), chiffre d'affaires cumulé (SUM OVER), variations en %

## 🛠️ Compétences techniques mobilisées

- **Jointures** : `INNER JOIN`, `LEFT JOIN` (dont détection d'absence via `LEFT JOIN ... IS NULL`)
- **CTE (Common Table Expressions)** : structuration des requêtes complexes avec `WITH`
- **Fonctions fenêtrées (Window Functions)** : `RANK()`, `LAG()`, `LEAD()`, `SUM() OVER()`, `AVG() OVER()`
- **Agrégations** : `SUM`, `AVG`, `COUNT`, `MAX`, `GROUP BY`, `HAVING`
- **Logique conditionnelle** : `CASE WHEN`
- **Fonctions de date** : `YEAR()`, `MONTH()`
- **Syntaxe SQL Server spécifique** : `TOP N`, `FORMAT()`, `NULLIF()`, `CAST()`

## 💻 Environnement

- SGBD : **SQL Server** (T-SQL)
- Le fichier `.sql` contient l'ensemble des requêtes, organisées par ordre croissant de complexité, chacune précédée d'un commentaire décrivant la question business traitée.

## 📌 À propos

Ce projet fait partie de mon portfolio data (SQL & Power BI), constitué dans le cadre du développement de mes compétences en analyse de données.

👉 Retrouvez mes autres projets sur [lien vers votre portfolio]

## 📬 Contact

N'hésitez pas à me contacter sur [LinkedIn](lien vers votre profil) pour toute question ou collaboration.
