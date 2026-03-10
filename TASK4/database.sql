CREATE DATABASE OrderManagement;
USE OrderManagement;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert Data
INSERT INTO Customers (name, email, city) VALUES
('Sanju', 'sanju@gmail.com', 'Chennai'),
('Rahul', 'rahul@gmail.com', 'Mumbai'),
('Anu', 'anu@gmail.com', 'Delhi');

INSERT INTO Products (product_name, price) VALUES
('Laptop', 50000),
('Phone', 20000),
('Headphones', 2000);

INSERT INTO Orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2026-02-01'),
(1, 3, 2, '2026-02-05'),
(2, 2, 1, '2026-02-10'),
(3, 3, 5, '2026-02-15'),
(2, 1, 1, '2026-02-18');

-- JOIN Query (Order History)
SELECT 
    c.name AS Customer,
    p.product_name AS Product,
    o.quantity,
    p.price,
    (o.quantity * p.price) AS Total_Amount,
    o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id
ORDER BY o.order_date DESC;

-- Highest Value Order
SELECT *
FROM (
    SELECT 
        o.order_id,
        c.name,
        (o.quantity * p.price) AS Total_Amount
    FROM Orders o
    JOIN Customers c ON o.customer_id = c.customer_id
    JOIN Products p ON o.product_id = p.product_id
) AS OrderTotals
WHERE Total_Amount = (
    SELECT MAX(o.quantity * p.price)
    FROM Orders o
    JOIN Products p ON o.product_id = p.product_id
);

-- Most Active Customer
SELECT name, Total_Orders
FROM (
    SELECT 
        c.name,
        COUNT(o.order_id) AS Total_Orders
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
) AS CustomerOrders
WHERE Total_Orders = (
    SELECT MAX(OrderCount)
    FROM (
        SELECT COUNT(order_id) AS OrderCount
        FROM Orders
        GROUP BY customer_id
    ) AS OrderCounts
);