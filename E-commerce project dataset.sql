---E-commerce_orders_dataset

--creat table with the name of Orders

CREATE TABLE Orders (
		order_id INT PRIMARY KEY,
		customer_id INT,
		customer_name VARCHAR(40),
		country VARCHAR(25),
		product_id VARCHAR(20),
		product_name VARCHAR(25),
		category VARCHAR(25),
		quantity INT,
		price INT,
		order_date DATE
);

--reterive table 
SELECT * FROM Orders

---Show all orders made by customers in Pakistan.
SELECT * FROM Orders
WHERE country = 'Pakistan';

--List all unique product categories.
SELECT DISTINCT(category) FROM Orders;

--Find the total number of orders in the dataset.
SELECT COUNT(*) AS total_orders FROM Orders

--Show the details of the first 10 orders.
SELECT * FROM Orders
LIMIT 10;

--Find all orders placed in the year 2023.
SELECT * FROM Orders
WHERE EXTRACT (YEAR FROM order_date) = 2023

---Count how many orders were made from each country.
SELECT country, COUNT(*) AS total_orders FROM Orders
GROUP BY country
ORDER BY total_orders DESC;

--- Find the total revenue generated (quantity × price).
SELECT SUM(quantity * price) FROM Orders

--- Show the top 5 most frequently ordered products.
SELECT  product_name , COUNT(*) AS total_orders
FROM Orders
GROUP BY product_name
ORDER BY total_orders DESC
LIMIT 5;


--Find the average order quantity for each product
SELECT product_name, ROUND(AVG(quantity),2) AS average_order 
FROM Orders
GROUP BY  product_name

--Show the total sales (revenue) for each category.
SELECT category, SUM(quantity * price) AS total_sale
FROM Orders
GROUP BY category;

---Find the customer who spent the most overall.
SELECT customer_name, SUM(quantity * price) AS total_spent
FROM Orders
GROUP BY customer_name
LIMIT 1;

---Show the top 3 customers from each country by spending.
SELECT customer_name, country , total_spent FROM (
SELECT customer_name ,country, SUM(quantity * price) AS total_spent,
RANK() OVER(PARTITION BY country ORDER BY SUM(quantity * price) DESC) AS rank_within_country
FROM orders
GROUP BY country, customer_name
) ranked_customer
WHERE rank_within_country <= 3
ORDER BY country,customer_name desc;


---Find the month with the highest sales.
SELECT TO_CHAR(order_date,'YYYY_MM') AS order_month, SUM(quantity * price) AS total_sale
FROM Orders
GROUP BY order_month
ORDER BY total_sale DESC;

---Find the total number of unique customers.
SELECT COUNT(DISTINCT customer_name ) AS unique_customer FROM Orders

---Show the most popular product category in Pakistan.
SELECT category , COUNT(*) AS total_orders FROM Orders
WHERE country = 'Pakistan'
GROUP BY category
ORDER BY total_orders DESC
LIMIT 1;

--Find customers who have placed more than 5 orders.
SELECT customer_name , COUNT(order_id) AS total_orders FROM Orders
GROUP BY customer_name
HAVING COUNT(order_id) >5
ORDER BY total_orders DESC;

--Find products that have been ordered more than 100 times (quantity sum).
SELECT product_name, SUM(quantity) AS total_quantity
FROM Orders
GROUP BY product_name
HAVING SUM(quantity) > 100
ORDER BY total_quantity DESC;

---Find the average revenue per customer.
SELECT customer_name, AVG(quantity * price) AS avg_revenue
FROM Orders
GROUP BY customer_name
ORDER BY avg_revenue DESC;

---Show all orders where quantity × price > 2000.
SELECT *
FROM Orders
WHERE (quantity * price) > 2000;

---Find the country that generated the highest revenue.
SELECT country, SUM(quantity * price) AS total_revenue
FROM Orders
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 1;

--- Project End
