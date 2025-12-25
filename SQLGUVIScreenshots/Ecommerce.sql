-- =========================================
-- E-Commerce Database Management System
-- =========================================

-- Create the ecommerce database
CREATE DATABASE ecommerce;

-- Use the ecommerce database
USE ecommerce;

-- =========================================
-- Create Tables
-- =========================================

-- Customers table: stores customer information
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique customer ID
    name VARCHAR(100) NOT NULL,           -- Customer name
    email VARCHAR(100) UNIQUE NOT NULL,   -- Customer email
    address VARCHAR(255)                  -- Customer address
);

-- Products table: stores product details
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique product ID
    name VARCHAR(100) NOT NULL,           -- Product name
    price DECIMAL(10,2) NOT NULL,         -- Product price
    description TEXT                     -- Product description
);

-- Orders table: stores order information
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique order ID
    customer_id INT NOT NULL,             -- Customer who placed the order
    order_date DATE NOT NULL,             -- Order date
    total_amount DECIMAL(10,2) NOT NULL,  -- Total order amount
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- =========================================
-- Insert Sample Data
-- =========================================

-- Insert sample customers
INSERT INTO customers (name, email, address) VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Chennai'),
('Anita Verma', 'anita@gmail.com', 'Bangalore'),
('Kiran Rao', 'kiran@gmail.com', 'Hyderabad');

-- Insert sample products
INSERT INTO products (name, price, description) VALUES
('Product A', 30.00, 'Basic product'),
('Product B', 60.00, 'Medium product'),
('Product C', 50.00, 'Advanced product'),
('Product D', 120.00, 'Premium product');

-- Insert sample orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 180.00),
(2, CURDATE() - INTERVAL 40 DAY, 90.00),
(1, CURDATE() - INTERVAL 5 DAY, 200.00),
(3, CURDATE() - INTERVAL 20 DAY, 150.00);

-- =========================================
-- Queries
-- =========================================

-- Retrieve customers who placed orders in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- Get total amount of all orders placed by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

-- Update the price of Product C using product ID
-- (Product C has id = 3)
UPDATE products
SET price = 45.00
WHERE id = 3;

-- Add a new column 'discount' to the products table
ALTER TABLE products
ADD discount DECIMAL(5,2) DEFAULT 0.00;

-- Retrieve the top 3 products with the highest price
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- =========================================
-- Database Normalization
-- =========================================

-- Create order_items table to normalize orders and products
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique order item ID
    order_id INT NOT NULL,                -- Reference to orders table
    product_id INT NOT NULL,              -- Reference to products table
    quantity INT NOT NULL,                -- Quantity of product
    price DECIMAL(10,2) NOT NULL,          -- Price at time of order
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 30.00),
(1, 4, 1, 120.00),
(3, 1, 3, 30.00),
(4, 2, 2, 60.00);

-- Retrieve names of customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- Join orders and customers to get customer name and order date
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Retrieve orders with total amount greater than 150
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- Retrieve the average total of all orders
SELECT AVG(total_amount) AS average_order_value
FROM orders;
