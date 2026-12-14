-- Q1. SELECT + WHERE + ORDER BY + LIMIT: top 5 biggest orders in March or later
SELECT order_id, order_date, amount
FROM orders
WHERE order_date >= '2026-03-01'
ORDER BY amount DESC
LIMIT 5;

-- Q2. GROUP BY: sales summary by category
SELECT p.category,
       COUNT(*)      AS orders,
       SUM(o.amount) AS total_sales,
       ROUND(AVG(o.amount), 2) AS avg_order
FROM orders o
JOIN products p ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Q3. JOIN: top 5 customers by total spend
SELECT c.name, c.city, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- Q4. LEFT JOIN: customers who have never ordered
SELECT c.name, c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Q5. CTE: monthly sales and how each month compares with the average month
WITH monthly AS (
  SELECT substr(order_date, 1, 7) AS month, SUM(amount) AS sales
  FROM orders
  GROUP BY month
)
SELECT month, sales,
       ROUND(sales - (SELECT AVG(sales) FROM monthly), 2) AS diff_from_avg
FROM monthly
ORDER BY month;

-- Q6. Window function: rank customers by spend inside each city
WITH spend AS (
  SELECT c.name, c.city, SUM(o.amount) AS total_spent
  FROM customers c
  JOIN orders o ON o.customer_id = c.customer_id
  GROUP BY c.customer_id
)
SELECT city, name, total_spent,
       RANK() OVER (PARTITION BY city ORDER BY total_spent DESC) AS rank_in_city
FROM spend
ORDER BY city, rank_in_city;
