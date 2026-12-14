# Advanced SQL

## What I did
Created a small SQLite shop database (`customers`, `products`, `orders`) and wrote 6 queries that answer business questions: WHERE with ORDER BY and LIMIT, GROUP BY, JOIN, LEFT JOIN, a CTE, and a window function (RANK).

## Files
- `schema.sql` creates the tables and data
- `queries.sql` the 6 queries
- `results/` the output of each query
- `shop.db` the database
- `screenshots/` my screenshots of running the queries

## How to run
Open `shop.db` in DB Browser for SQLite (or run `sqlite3 shop.db < queries.sql`).

## Choices I made
(explain in your own words: why a JOIN here, why a CTE for monthly sales, why LEFT JOIN for customers with no orders)

## One thing I would do differently
(write one thing in your own words)
