CREATE DATABASE online_sales;
USE online_sales;

# Create Table
CREATE TABLE orders (
	order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    amount DECIMAL (10,2) NOT NULL,
    product_id INT NOT NULL
);

# Insert data in table
INSERT INTO orders (order_id, order_date, amount, product_id) VALUES
(1, '2024-01-15', 500.00, 101),
(2, '2024-01-20', 300.00, 102),
(3, '2024-02-05', 150.00, 103),
(4, '2024-02-18', 200.00, 101),
(5, '2024-03-02', 450.00, 104),
(6, '2024-03-10', 600.00, 105),
(7, '2024-01-25', 700.00, 106),
(8, '2024-02-22', 250.00, 107);

SELECT * FROM orders;

# Extract Year and Month
SELECT
	order_id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month
FROM orders;

# Group by Year and Month
SELECT
	YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month
FROM orders
GROUP BY order_year, order_month

# Add SUM() for total revenue
SELECT 
	YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY order_year, order_month;

# Add COUNT() for order volume
SELECT 
	YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY order_year, order_month;

SELECT 
	YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year ASC, order_month ASC;

# Limit to specific date range
SELECT 
	YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-02-29'
GROUP BY order_year, order_month
ORDER BY order_year ASC, order_month ASC;

	