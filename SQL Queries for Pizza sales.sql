-- creating table
CREATE TABLE pizza_sales (
    pizza_id INT PRIMARY KEY,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10, 2),
    total_price DECIMAL(10, 2),
    pizza_size VARCHAR(10),
    pizza_category VARCHAR(50),
    pizza_ingredients VARCHAR(255),
    pizza_name VARCHAR(100)
);

-- Loaded data into the table

-- find total revenue
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;

-- find average order value by distinct count of order id
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS avg_order_value
FROM pizza_sales;

-- total pizzas sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

-- total orders placed
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

-- average pizzas per order
SELECT COUNT(DISTINCT pizza_id) / COUNT(DISTINCT order_id) AS avg_pizzas_per_order
FROM pizza_sales;

-- daily trend for total orders
SELECT DATENAME (DW, order_date) AS order_day,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATENAME (DW, order_date)
ORDER BY total_orders DESC;

-- hourly trend for total orders
SELECT DATEPART (HOUR, order_time) AS order_hour,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATEPART (HOUR, order_time)
ORDER BY total_orders DESC;

-- percentage of total sales by pizza category
SELECT pizza_category,
SUM (total_price) * 100 / (SELECT SUM (total_price) FROM pizza_sales)
AS percentage_of_total_sales
FROM pizza_sales
GROUP BY pizza_category
ORDER BY percentage_of_total_sales DESC;

-- percentage of total sales by pizza size
SELECT pizza_size,
SUM (total_price) * 100 / (SELECT SUM (total_price) FROM pizza_sales)
AS percentage_of_total_sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY percentage_of_total_sales DESC;

-- top 5 best selling pizzas by pizza category
SELECT pizza_category,
SUM (quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_pizzas_sold DESC;

-- top 5 best selling pizzas by pizza name
SELECT TOP 5 pizza_name,
SUM (quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold DESC;

-- top 5 worst selling pizzas by pizza name
SELECT TOP 5 pizza_name,
SUM (quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold ASC;