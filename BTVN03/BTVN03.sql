CREATE DATABASE order_function;
USE order_function;

CREATE TABLE CUSTOMERS(
	id_customer INT PRIMARY KEY,
    name_customer VARCHAR(100) NOT NULL
);

CREATE TABLE ORDERS(
	id_order INT PRIMARY KEY,
    date_order TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    name_product_order VARCHAR(100) NOT NULL,
    total_price DECIMAL(10,2) CHECK(total_price>0),
	customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id_customer)
);