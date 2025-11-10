#################################       Database Schema Creation           ############################################################
-- Create Database
CREATE DATABASE ProductSalesAnalysis;
USE ProductSalesAnalysis;

-- Create Tables
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    registration_date DATE,
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    cost DECIMAL(10,2),
    stock_quantity INT,
    supplier VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


#####################################################################################################################
######################                    Insert Sample Data      ###################################################
-- Insert Customers
INSERT INTO Customers (first_name, last_name, email, phone, registration_date, city, country) VALUES
('John', 'Smith', 'john.smith@email.com', '123-456-7890', '2023-01-15', 'New York', 'USA'),
('Maria', 'Garcia', 'maria.garcia@email.com', '123-456-7891', '2023-02-20', 'Los Angeles', 'USA'),
('David', 'Johnson', 'david.johnson@email.com', '123-456-7892', '2023-01-10', 'Chicago', 'USA'),
('Sarah', 'Williams', 'sarah.williams@email.com', '123-456-7893', '2023-03-05', 'Houston', 'USA'),
('James', 'Brown', 'james.brown@email.com', '123-456-7894', '2023-02-28', 'Phoenix', 'USA'),
('Lisa', 'Davis', 'lisa.davis@email.com', '123-456-7895', '2023-01-22', 'Philadelphia', 'USA'),
('Robert', 'Miller', 'robert.miller@email.com', '123-456-7896', '2023-03-15', 'San Antonio', 'USA'),
('Jennifer', 'Wilson', 'jennifer.wilson@email.com', '123-456-7897', '2023-02-10', 'San Diego', 'USA'),
('Michael', 'Moore', 'michael.moore@email.com', '123-456-7898', '2023-01-30', 'Dallas', 'USA'),
('Jessica', 'Taylor', 'jessica.taylor@email.com', '123-456-7899', '2023-03-01', 'San Jose', 'USA');

-- Insert Products
INSERT INTO Products (product_name, category, price, cost, stock_quantity, supplier) VALUES
('iPhone 14', 'Electronics', 999.99, 650.00, 50, 'Apple Inc.'),
('Samsung Galaxy S23', 'Electronics', 849.99, 550.00, 75, 'Samsung Electronics'),
('MacBook Pro', 'Electronics', 1999.99, 1200.00, 30, 'Apple Inc.'),
('Dell XPS 13', 'Electronics', 1199.99, 800.00, 40, 'Dell Technologies'),
('Nike Air Max', 'Footwear', 129.99, 65.00, 100, 'Nike Inc.'),
('Adidas Ultraboost', 'Footwear', 179.99, 85.00, 80, 'Adidas AG'),
('Levi''s Jeans', 'Clothing', 79.99, 35.00, 150, 'Levi Strauss & Co.'),
('H&M T-Shirt', 'Clothing', 19.99, 8.00, 200, 'H&M Group'),
('Sony Headphones', 'Electronics', 299.99, 150.00, 60, 'Sony Corporation'),
('KitchenAid Mixer', 'Home Appliances', 399.99, 220.00, 25, 'Whirlpool Corporation');

-- Insert Orders
INSERT INTO Orders (customer_id, order_date, total_amount, status) VALUES
(1, '2024-01-05', 999.99, 'Delivered'),
(2, '2024-01-08', 849.99, 'Delivered'),
(3, '2024-01-10', 1999.99, 'Processing'),
(4, '2024-01-12', 129.99, 'Delivered'),
(5, '2024-01-15', 179.99, 'Shipped'),
(1, '2024-01-18', 299.99, 'Delivered'),
(6, '2024-01-20', 79.99, 'Delivered'),
(7, '2024-01-22', 1199.99, 'Processing'),
(8, '2024-01-25', 19.99, 'Delivered'),
(9, '2024-01-28', 399.99, 'Shipped');

-- Insert Order Items
INSERT INTO Order_Items (order_id, product_id, quantity, unit_price, subtotal) VALUES
(1, 1, 1, 999.99, 999.99),
(2, 2, 1, 849.99, 849.99),
(3, 3, 1, 1999.99, 1999.99),
(4, 5, 1, 129.99, 129.99),
(5, 6, 1, 179.99, 179.99),
(6, 9, 1, 299.99, 299.99),
(7, 7, 1, 79.99, 79.99),
(8, 4, 1, 1199.99, 1199.99),
(9, 8, 1, 19.99, 19.99),
(10, 10, 1, 399.99, 399.99);


#####################################################################################################################
#											SQL Analysis Queries												    #
######################                    Basic Sales Analysis      ###################################################
-- Total Sales Revenue
SELECT SUM(total_amount) AS total_revenue
FROM Orders;

-- Monthly Sales Trend
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS monthly_revenue,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Average Order Value
SELECT AVG(total_amount) AS average_order_value
FROM Orders;

######################################################################################################################												    #
######################                    Product Performance Analysis      ###################################################
-- Top Selling Products by Revenue
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue,
    AVG(oi.unit_price) AS average_price
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC;

-- Product Profitability Analysis
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.subtotal) AS total_revenue,
    SUM(oi.quantity * p.cost) AS total_cost,
    SUM(oi.subtotal - (oi.quantity * p.cost)) AS total_profit,
    ROUND((SUM(oi.subtotal - (oi.quantity * p.cost)) / SUM(oi.subtotal)) * 100, 2) AS profit_margin_percent
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_profit DESC;

-- Stock Level Analysis
SELECT 
    product_name,
    category,
    stock_quantity,
    CASE 
        WHEN stock_quantity < 20 THEN 'Low Stock'
        WHEN stock_quantity BETWEEN 20 AND 50 THEN 'Medium Stock'
        ELSE 'High Stock'
    END AS stock_status
FROM Products
ORDER BY stock_quantity ASC;

######################################################################################################################												    #
######################                    Customer Analysis        ###################################################
-- Top Customers by Spending
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    AVG(o.total_amount) AS avg_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name, c.city
ORDER BY total_spent DESC;

-- Customer Segmentation by Purchase Frequency
SELECT 
    customer_segment,
    COUNT(*) AS customer_count,
    AVG(total_spent) AS avg_spending
FROM (
    SELECT 
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        COUNT(o.order_id) AS order_count,
        SUM(o.total_amount) AS total_spent,
        CASE 
            WHEN COUNT(o.order_id) >= 3 THEN 'Frequent Buyer'
            WHEN COUNT(o.order_id) = 2 THEN 'Occasional Buyer'
            ELSE 'One-time Buyer'
        END AS customer_segment
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, customer_name
) AS customer_stats
GROUP BY customer_segment;

######################################################################################################################												    #
######################                   4. Category Analysis        ###################################################
-- Sales by Product Category
SELECT 
    p.category,
    COUNT(oi.order_item_id) AS total_items_sold,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.subtotal) AS total_revenue,
    ROUND(SUM(oi.subtotal) * 100 / (SELECT SUM(total_amount) FROM Orders), 2) AS revenue_percentage
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Category Performance by Month
SELECT 
    p.category,
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    SUM(oi.subtotal) AS monthly_revenue,
    COUNT(oi.order_item_id) AS items_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
JOIN Orders o ON oi.order_id = o.order_id
GROUP BY p.category, YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month, monthly_revenue DESC;

######################################################################################################################												    #
######################                   5. Advanced Analytical Queries        ###################################################
-- Customer Lifetime Value (CLV) Analysis
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    DATEDIFF(CURDATE(), MIN(o.order_date)) AS days_since_first_purchase,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    ROUND(SUM(o.total_amount) / COUNT(o.order_id), 2) AS avg_order_value,
    ROUND(SUM(o.total_amount) / DATEDIFF(CURDATE(), MIN(o.order_date)) * 30, 2) AS estimated_monthly_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC;

-- Product Cross-Selling Analysis
SELECT 
    p1.product_name AS product_a,
    p2.product_name AS product_b,
    COUNT(*) AS times_bought_together
FROM Order_Items oi1
JOIN Order_Items oi2 ON oi1.order_id = oi2.order_id AND oi1.product_id < oi2.product_id
JOIN Products p1 ON oi1.product_id = p1.product_id
JOIN Products p2 ON oi2.product_id = p2.product_id
GROUP BY p1.product_name, p2.product_name
ORDER BY times_bought_together DESC;

-- Sales Growth Rate (Month over Month)
WITH monthly_sales AS (
    SELECT 
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,
        SUM(total_amount) AS monthly_revenue,
        LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS prev_month_revenue
    FROM Orders
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT 
    year,
    month,
    monthly_revenue,
    prev_month_revenue,
    ROUND(((monthly_revenue - prev_month_revenue) / prev_month_revenue) * 100, 2) AS growth_rate_percent
FROM monthly_sales
ORDER BY year, month;


######################################################################################################################												    #
######################                   6. Business Intelligence Queries        #####################################
-- Daily Sales Performance (No changes needed - no joins, no ambiguity)
SELECT 
    order_date,
    COUNT(order_id) AS orders_count,
    SUM(total_amount) AS daily_revenue,
    AVG(total_amount) AS avg_order_value
FROM Orders
GROUP BY order_date
ORDER BY order_date DESC;

-- Customer Acquisition by Month (Fixed ambiguity)
SELECT 
    YEAR(c.registration_date) AS year,
    MONTH(c.registration_date) AS month,
    COUNT(c.customer_id) AS new_customers,
    SUM(CASE WHEN o.order_id IS NOT NULL THEN 1 ELSE 0 END) AS converted_customers,
    ROUND(SUM(CASE WHEN o.order_id IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(c.customer_id), 2) AS conversion_rate
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY YEAR(c.registration_date), MONTH(c.registration_date)
ORDER BY year, month;

-- Inventory Turnover Analysis (No changes needed - no ambiguity)
SELECT 
    p.product_name,
    p.category,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS total_sold,
    CASE 
        WHEN COALESCE(SUM(oi.quantity), 0) = 0 THEN 0
        ELSE ROUND(p.stock_quantity / NULLIF(SUM(oi.quantity), 0), 2)
    END AS months_of_supply
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category, p.stock_quantity
ORDER BY months_of_supply DESC;