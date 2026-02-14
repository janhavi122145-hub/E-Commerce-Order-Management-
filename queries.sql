-- PostgreSQL SQL queries for E-Commerce Order Management

-- Creating tables
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2),
    stock_quantity INT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP,
    status VARCHAR(20)
);

-- Inserting data
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890'),
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210');

INSERT INTO products (product_name, price, stock_quantity) VALUES
('Laptop', 999.99, 10),
('Headphones', 199.99, 50);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-02-14 03:45:00', 'Shipped'),
(2, '2026-02-14 03:50:00', 'Pending');

-- JOIN queries
SELECT o.order_id, c.first_name, c.last_name, p.product_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- Indexing
CREATE INDEX idx_customer_email ON customers(email);
CREATE INDEX idx_product_name ON products(product_name);

-- Backup and restore procedures
-- Backup
pg_dump -U username -F c -b -v -f "backup_file_name.backup" database_name;

-- Restore
pg_restore -U username -d database_name -v "backup_file_name.backup";