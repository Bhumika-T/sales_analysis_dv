CREATE DATABASE sales_customer_project;
USE sales_customer_project;
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    customer_id INT,
    region VARCHAR(50),
    product_name VARCHAR(100),
    category VARCHAR(50),
    sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    discount DECIMAL(5,2),
    quantity INT
);
SELECT COUNT(*) FROM orders_new;
SELECT * FROM orders_new LIMIT 5;
ALTER TABLE orders_new
CHANGE `Order Id` order_id INT,
CHANGE `Order Date` order_date TEXT,
CHANGE `Ship Mode` ship_mode TEXT,
CHANGE `Sub Category` sub_category TEXT,
CHANGE `Product Id` product_id TEXT,
CHANGE `cost price` cost_price INT,
CHANGE `List Price` list_price INT,
CHANGE `Discount Percent` discount_percent INT;
SELECT order_date FROM orders_new LIMIT 5;
SET SQL_SAFE_UPDATES = 0;
UPDATE orders_new
SET order_date = STR_TO_DATE(order_date, '%Y-%m-%d');
ALTER TABLE orders_new
MODIFY order_date DATE;
DESCRIBE orders_new;
SELECT order_date FROM orders_new LIMIT 5;
ALTER TABLE orders_new
ADD sales DECIMAL(10,2);
UPDATE orders_new
SET sales = list_price * quantity * (1 - discount_percent / 100);
SELECT
    order_id,
    list_price,
    quantity,
    discount_percent,
    sales
FROM orders_new
LIMIT 5;
ALTER TABLE orders_new
ADD profit DECIMAL(10,2);
UPDATE orders_new
SET profit = sales - (cost_price * quantity);
SELECT
    order_id,
    sales,
    cost_price,
    quantity,
    profit
FROM orders_new
LIMIT 5;
SELECT
    SUM(sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit,
    SUM(quantity <= 0) AS invalid_quantity
FROM orders_new;
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(sales) AS total_revenue
FROM orders_new
GROUP BY year, month
ORDER BY year, month;
SELECT
    region,
    SUM(sales) AS revenue,
    SUM(profit) AS profit
FROM orders_new
GROUP BY region
ORDER BY revenue DESC;
SELECT
    category,
    SUM(sales) AS revenue,
    SUM(profit) AS profit
FROM orders_new
GROUP BY category
ORDER BY revenue DESC;
SELECT
    discount_percent,
    SUM(sales) AS revenue,
    SUM(profit) AS profit
FROM orders_new
GROUP BY discount_percent
ORDER BY discount_percent;
SELECT
    product_id,
    SUM(sales) AS revenue
FROM orders_new
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;
SELECT
    segment,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS revenue,
    SUM(profit) AS profit
FROM orders_new
GROUP BY segment
ORDER BY revenue DESC;
SELECT
    ship_mode,
    COUNT(order_id) AS orders,
    SUM(sales) AS revenue
FROM orders_new
GROUP BY ship_mode;
SELECT * FROM orders_new;

