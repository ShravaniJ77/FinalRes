-- Database Schema for Restaurant Management System

CREATE TABLE IF NOT EXISTS Categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS MenuItems (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    name TEXT NOT NULL,
    price REAL NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(id)
);

CREATE TABLE IF NOT EXISTS Orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    table_number INTEGER NOT NULL,
    status TEXT NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS OrderItems (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER,
    menu_item_id INTEGER,
    quantity INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (order_id) REFERENCES Orders(id),
    FOREIGN KEY (menu_item_id) REFERENCES MenuItems(id)
);

CREATE TABLE IF NOT EXISTS Bills (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER UNIQUE,
    total_amount REAL NOT NULL,
    paid_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES Orders(id)
);

-- Seed Data for Categories
INSERT OR IGNORE INTO Categories (name) VALUES ('Appetizers'), ('Main Course'), ('Desserts'), ('Beverages');

-- Seed Data for MenuItems (Assuming IDs match the above inserts: 1=Appetizers, 2=Main Course, 3=Desserts, 4=Beverages)
INSERT OR IGNORE INTO MenuItems (category_id, name, price) VALUES 
(1, 'Spring Rolls', 5.99),
(1, 'Garlic Bread', 4.99),
(2, 'Margherita Pizza', 12.99),
(2, 'Spaghetti Carbonara', 14.99),
(2, 'Grilled Chicken Burger', 11.99),
(3, 'Cheesecake', 6.99),
(3, 'Chocolate Lava Cake', 7.99),
(4, 'Coca Cola', 1.99),
(4, 'Iced Tea', 2.49);
