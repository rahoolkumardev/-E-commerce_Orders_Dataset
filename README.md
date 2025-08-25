# E-commerce_Orders_Dataset
This repository contains a collection of SQL queries for analyzing an e-commerce orders dataset. The queries are designed to help you retrieve and analyze key business metrics such as sales performance, customer behavior, and product popularity.

Table of Contents
Database and Table Creation

Basic Queries

Aggregation Queries

Ranking and Window Function Queries

Filtering and Conditional Queries

1. Database and Table Creation
This section includes the SQL commands to set up the database table for the e-commerce orders data.

Create Orders Table: Defines the structure of the Orders table with columns for order_id, customer_id, product_name, and more.

SQL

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
Retrieve All Data: A simple query to view all records in the Orders table.

SQL

SELECT * FROM Orders;
2. Basic Queries
These queries are used for retrieving specific subsets of data from the table.

Orders by Country: Lists all orders placed by customers in Pakistan.

SQL

SELECT * FROM Orders
WHERE country = 'Pakistan';
Unique Product Categories: Shows a list of all distinct product categories available in the dataset.

SQL

SELECT DISTINCT(category) FROM Orders;
First 10 Orders: Displays the details of the first 10 orders recorded.

SQL

SELECT * FROM Orders
LIMIT 10;
Orders in 2023: Finds all orders that were placed in the year 2023.

SQL

SELECT * FROM Orders
WHERE EXTRACT (YEAR FROM order_date) = 2023;
3. Aggregation Queries
This set of queries uses aggregate functions to summarize data and calculate key metrics.

Total Number of Orders: Counts the total number of orders in the dataset.

SQL

SELECT COUNT(*) AS total_orders FROM Orders;
Total Revenue: Calculates the total revenue generated from all orders.

SQL

SELECT SUM(quantity * price) FROM Orders;
Orders per Country: Counts the number of orders for each country and orders the results from the country with the most orders to the least.

SQL

SELECT country, COUNT(*) AS total_orders FROM Orders
GROUP BY country
ORDER BY total_orders DESC;
Top 5 Most Ordered Products: Identifies the top 5 products based on the total number of times they have been ordered.

SQL

SELECT  product_name, COUNT(*) AS total_orders
FROM Orders
GROUP BY product_name
ORDER BY total_orders DESC
LIMIT 5;
Average Order Quantity per Product: Calculates the average quantity of each product ordered.

SQL

SELECT product_name, ROUND(AVG(quantity),2) AS average_order
FROM Orders
GROUP BY  product_name;
Total Sales by Category: Calculates the total sales (revenue) for each product category.

SQL

SELECT category, SUM(quantity * price) AS total_sale
FROM Orders
GROUP BY category;
Customer with Highest Spending: Finds the customer who has spent the most money overall.

SQL

SELECT customer_name, SUM(quantity * price) AS total_spent
FROM Orders
GROUP BY customer_name
LIMIT 1;
Month with Highest Sales: Determines the month that had the highest total sales revenue.

SQL

SELECT TO_CHAR(order_date,'YYYY_MM') AS order_month, SUM(quantity * price) AS total_sale
FROM Orders
GROUP BY order_month
ORDER BY total_sale DESC;
Total Unique Customers: Counts the total number of unique customers in the dataset.

SQL

SELECT COUNT(DISTINCT customer_name) AS unique_customer FROM Orders;
Most Popular Category in Pakistan: Identifies the most frequently ordered product category specifically in Pakistan.

SQL

SELECT category, COUNT(*) AS total_orders FROM Orders
WHERE country = 'Pakistan'
GROUP BY category
ORDER BY total_orders DESC
LIMIT 1;
Average Revenue per Customer: Calculates the average revenue generated per customer.

SQL

SELECT customer_name, AVG(quantity * price) AS avg_revenue
FROM Orders
GROUP BY customer_name
ORDER BY avg_revenue DESC;
Country with Highest Revenue: Finds the country that has generated the highest total revenue.

SQL

SELECT country, SUM(quantity * price) AS total_revenue
FROM Orders
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 1;
4. Ranking and Window Function Queries
These queries use window functions to perform ranking and more complex analytical operations.

Top 3 Customers by Spending per Country: Ranks customers within each country by their total spending and shows the top 3 from each.

SQL

SELECT customer_name, country, total_spent
FROM (
    SELECT
        customer_name,
        country,
        SUM(quantity * price) AS total_spent,
        RANK() OVER(PARTITION BY country ORDER BY SUM(quantity * price) DESC) AS rank_within_country
    FROM orders
    GROUP BY country, customer_name
) ranked_customer
WHERE rank_within_country <= 3
ORDER BY country, customer_name DESC;
5. Filtering and Conditional Queries
These queries use HAVING and WHERE clauses to filter data based on specific conditions.

Customers with More than 5 Orders: Identifies customers who have placed more than 5 orders.

SQL

SELECT customer_name, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_name
HAVING COUNT(order_id) > 5
ORDER BY total_orders DESC;
Products Ordered More Than 100 Times: Finds products for which the total quantity ordered exceeds 100.

SQL

SELECT product_name, SUM(quantity) AS total_quantity
FROM Orders
GROUP BY product_name
HAVING SUM(quantity) > 100
ORDER BY total_quantity DESC;
Orders with High Revenue: Lists all orders where the total price (quantity × price) is greater than 2000.

SQL

SELECT *
FROM Orders
WHERE (quantity * price) > 2000;
