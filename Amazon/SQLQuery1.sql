use Amazon_;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customers;
-- creation de la table orders 

CREATE TABLE orders
(
order_id INT PRIMARY KEY, 	
order_date	DATE,
customer_id	INT, -- FK
seller_id INT, -- FK 
order_status VARCHAR(15),
--CONSTRAINT orders_fk_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
--CONSTRAINT orders_fk_sellers FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

-- insersion de données

BULK INSERT orders

FROM 'C:\Projet SQL\Ventes_Amazon\Data\orders.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- La ligne 1 contient les en-têtes
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
    );
    


-- creation de la table produits 

CREATE TABLE products
(
product_id INT PRIMARY KEY,	
product_name VARCHAR(50),	
price	FLOAT,
cogs	FLOAT,
category_id INT, -- FK 
--CONSTRAINT product_fk_category FOREIGN KEY(category_id) REFERENCES category(category_id)
);
BULK INSERT products
FROM 'C:\Projet SQL\Ventes_Amazon\Data\products.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- La ligne 1 contient les en-têtes
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
    );
   

   -- creation de la table orders items
   CREATE TABLE order_items
(
order_item_id INT PRIMARY KEY,
order_id INT,	-- FK 
product_id INT, -- FK
quantity INT,	
price_per_unit FLOAT,
--CONSTRAINT order_items_fk_orders FOREIGN KEY (order_id) REFERENCES orders(order_id),
--CONSTRAINT order_items_fk_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);

BULK INSERT order_items
FROM 'C:\Projet SQL\Ventes_Amazon\Data\order_items.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- La ligne 1 contient les en-têtes
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
    );

    
    CREATE TABLE inventory
(
inventory_id INT PRIMARY KEY,
product_id INT, -- FK
stock INT,
warehouse_id INT,
last_stock_date DATE,
--CONSTRAINT inventory_fk_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);
    
 BULK INSERT inventory
FROM 'C:\Projet SQL\Ventes_Amazon\Data\inventory.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- La ligne 1 contient les en-têtes
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
    );
    CREATE TABLE customers
(
customer_id INT PRIMARY KEY,	
first_name	VARCHAR(20),
last_name	VARCHAR(20),
state VARCHAR(20)
);
   
 BULK INSERT customers
FROM 'C:\Projet SQL\Ventes_Amazon\Data\customers.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- La ligne 1 contient les en-têtes
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
    );
    select * from customers