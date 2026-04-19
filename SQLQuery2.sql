/* Supplier */

CREATE TABLE Supplier (
    supplier_id VARCHAR(20) NOT NULL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_website VARCHAR(255) NULL
);

/* Product */

CREATE TABLE Product (
    product_id VARCHAR(20) NOT NULL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    discontinued_status VARCHAR(50) NULL,
    category VARCHAR(50) NULL,
    unit_price DECIMAL(10,2) NULL,
    supplier_id VARCHAR(20) NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

/*  Customer */

CREATE TABLE Customer (
    customer_id VARCHAR(20) NOT NULL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    address_line VARCHAR(255) NULL,
    phone VARCHAR(30) NULL,
    email VARCHAR(100) NULL,
    website VARCHAR(255) NULL,
    customer_type VARCHAR(50) NULL,
    state_region VARCHAR(50) NULL
);

/* Warehouse */

CREATE TABLE Warehouse (
    warehouse_id VARCHAR(20) NOT NULL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NULL
);

/* StorageLocation */

CREATE TABLE StorageLocation (
    location_id VARCHAR(20) NOT NULL PRIMARY KEY,
    warehouse_id VARCHAR(20) NOT NULL,
    location_code VARCHAR(50) NOT NULL,
    zone_type VARCHAR(50) NULL,
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

/* Employee */

CREATE TABLE Employee (
    employee_id VARCHAR(20) NOT NULL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    role_name VARCHAR(50) NULL
);

/* PurchaseOrder */

CREATE TABLE PurchaseOrder (
    po_id VARCHAR(20) NOT NULL PRIMARY KEY,
    supplier_id VARCHAR(20) NOT NULL,
    warehouse_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    expected_receipt_date DATE NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

/* GoodsReceipt */

CREATE TABLE GoodsReceipt (
    receipt_id VARCHAR(20) NOT NULL PRIMARY KEY,
    po_id VARCHAR(20) NOT NULL,
    actual_receipt_date DATE NOT NULL,
    receipt_status VARCHAR(20) NULL,
    FOREIGN KEY (po_id) REFERENCES PurchaseOrder(po_id)
);

/* SalesOrder */

CREATE TABLE SalesOrder (
    sales_order_id VARCHAR(20) NOT NULL PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    warehouse_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    required_ship_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

/* SalesOrderLine */

CREATE TABLE SalesOrderLine (
    order_line_id VARCHAR(20) NOT NULL PRIMARY KEY,
    sales_order_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(20) NOT NULL,
    ordered_qty INT NOT NULL,
    FOREIGN KEY (sales_order_id) REFERENCES SalesOrder(sales_order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

/* Shipment */

CREATE TABLE Shipment (
    shipment_id VARCHAR(20) NOT NULL PRIMARY KEY,
    sales_order_id VARCHAR(20) NOT NULL,
    warehouse_id VARCHAR(20) NOT NULL,
    actual_ship_date DATE NOT NULL,
    shipment_status VARCHAR(20) NULL,
    FOREIGN KEY (sales_order_id) REFERENCES SalesOrder(sales_order_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id)
);

/* PickLine */

CREATE TABLE PickLine (
    pick_id VARCHAR(20) NOT NULL PRIMARY KEY,
    order_line_id VARCHAR(20) NOT NULL,
    employee_id VARCHAR(20) NOT NULL,
    picked_qty INT NOT NULL,
    FOREIGN KEY (order_line_id) REFERENCES SalesOrderLine(order_line_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

/* Inventory */

CREATE TABLE Inventory (
    inventory_id VARCHAR(20) NOT NULL PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    location_id VARCHAR(20) NOT NULL,
    on_hand_qty INT NOT NULL,
    last_updated DATETIME NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (location_id) REFERENCES StorageLocation(location_id)
);

/* InventoryCount */

CREATE TABLE InventoryCount (
    count_id VARCHAR(20) NOT NULL PRIMARY KEY,
    inventory_id VARCHAR(20) NOT NULL,
    employee_id VARCHAR(20) NOT NULL,
    counted_qty INT NOT NULL,
    count_date DATE NOT NULL,
    FOREIGN KEY (inventory_id) REFERENCES Inventory(inventory_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);


/* BULK INSERT data into the Supplier table */

BULK INSERT Supplier
FROM 'C:\Users\Admin\Desktop\SQL\csv\master_build.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

SELECT * FROM Supplier;

/* BULK INSERT data into the Product table */

BULK INSERT Product
FROM 'C:\Users\Admin\Desktop\SQL\csv\Product_master_clean.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    CODEPAGE = '65001'
);

SELECT * FROM Product;

DELETE FROM Product;

ALTER TABLE Product
ALTER COLUMN product_name VARCHAR(600) NOT NULL;

/* BULK INSERT data into the Customer table */

BULK INSERT Customer
FROM 'C:\Users\Admin\Desktop\SQL\csv\Customer_master_clean.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    CODEPAGE = '1252'
);

SELECT * FROM Customer;

/* Dummy data */
/* Warehouse (2 rows) */

INSERT INTO Warehouse (warehouse_id, warehouse_name, city) VALUES
('W1', 'Sydney Warehouse', 'Sydney'),
('W2', 'Melbourne Warehouse', 'Melbourne');


/* StorageLocation (5 rows) */
INSERT INTO StorageLocation (location_id, warehouse_id, location_code, zone_type) VALUES
('L1', 'W1', 'SYD-AMB-01', 'Ambient'),
('L2', 'W1', 'SYD-CHL-01', 'Chilled'),
('L3', 'W2', 'MEL-AMB-01', 'Ambient'),
('L4', 'W2', 'MEL-CHL-01', 'Chilled');

INSERT INTO StorageLocation (location_id, warehouse_id, location_code, zone_type)
VALUES ('L5', 'W1', 'SYD-AMB-02', 'Ambient');

/* Employee (4 rows) */
INSERT INTO Employee (employee_id, employee_name, role_name) VALUES
('E1', 'Emma Lee', 'Picker'),
('E2', 'Daniel Wong', 'Picker'),
('E3', 'Olivia Chen', 'Receiver'),
('E4', 'Noah Liu', 'Counter');


/* PurchaseOrder (5 rows) */
INSERT INTO PurchaseOrder (po_id, supplier_id, warehouse_id, order_date, expected_receipt_date) VALUES
('PO1', 'SUP001', 'W1', '2026-04-01', '2026-04-05'),
('PO2', 'SUP002', 'W1', '2026-04-02', '2026-04-06'),
('PO3', 'SUP003', 'W2', '2026-04-03', '2026-04-07'),
('PO4', 'SUP004', 'W2', '2026-04-04', '2026-04-08'),
('PO5', 'SUP002', 'W2', '2026-04-05', '2026-04-09');


/* GoodsReceipt (5 rows) */
INSERT INTO GoodsReceipt (receipt_id, po_id, actual_receipt_date, receipt_status) VALUES
('GR1', 'PO1', '2026-04-05', 'On Time'),
('GR2', 'PO2', '2026-04-08', 'Late'),
('GR3', 'PO3', '2026-04-07', 'On Time'),
('GR4', 'PO4', '2026-04-10', 'Late'),
('GR5', 'PO5', '2026-04-09', 'On Time');


/* SalesOrder (5 rows) */
INSERT INTO SalesOrder (sales_order_id, customer_id, warehouse_id, order_date, required_ship_date) VALUES
('SO1', 'CUS001', 'W1', '2026-04-06', '2026-04-08'),
('SO2', 'CUS002', 'W1', '2026-04-06', '2026-04-09'),
('SO3', 'CUS003', 'W2', '2026-04-07', '2026-04-10'),
('SO4', 'CUS004', 'W2', '2026-04-07', '2026-04-11'),
('SO5', 'CUS005', 'W1', '2026-04-08', '2026-04-12');


/* SalesOrderLine (5 rows) */
INSERT INTO SalesOrderLine (order_line_id, sales_order_id, product_id, ordered_qty) VALUES
('SOL1', 'SO1', 'ONE30045', 10),
('SOL2', 'SO2', 'MOL9005', 8),
('SOL3', 'SO3', 'HATS1', 12),
('SOL4', 'SO4', 'FGTS0495', 6),
('SOL5', 'SO5', 'ONE30047', 15);


/* Shipment (5 rows) */
INSERT INTO Shipment (shipment_id, sales_order_id, warehouse_id, actual_ship_date, shipment_status) VALUES
('SH1', 'SO1', 'W1', '2026-04-08', 'On Time'),
('SH2', 'SO2', 'W1', '2026-04-10', 'Late'),
('SH3', 'SO3', 'W2', '2026-04-10', 'On Time'),
('SH4', 'SO4', 'W2', '2026-04-12', 'Late'),
('SH5', 'SO5', 'W1', '2026-04-12', 'On Time');


/* PickLine (5 rows) */
INSERT INTO PickLine (pick_id, order_line_id, employee_id, picked_qty) VALUES
('PK1', 'SOL1', 'E1', 10),
('PK2', 'SOL2', 'E1', 7),
('PK3', 'SOL3', 'E2', 12),
('PK4', 'SOL4', 'E2', 6),
('PK5', 'SOL5', 'E1', 16);


/* Inventory (5 rows) */
INSERT INTO Inventory (inventory_id, product_id, location_id, on_hand_qty, last_updated) VALUES
('INV1', 'ONE30045', 'L1', 100, '2026-04-10 09:00:00'),
('INV2', 'MOL9005',  'L2', 80,  '2026-04-10 09:30:00'),
('INV3', 'HATS1',    'L3', 120, '2026-04-10 10:00:00'),
('INV4', 'FGTS0495', 'L4', 60,  '2026-04-10 10:30:00'),
('INV5', 'ONE30047', 'L1', 150, '2026-04-10 11:00:00');

UPDATE Inventory
SET location_id = 'L5'
WHERE inventory_id = 'INV5';


/* InventoryCount (5 rows) */
INSERT INTO InventoryCount (count_id, inventory_id, employee_id, counted_qty, count_date) VALUES
('IC1', 'INV1', 'E4', 100, '2026-04-11'),
('IC2', 'INV2', 'E4', 78,  '2026-04-11'),
('IC3', 'INV3', 'E4', 120, '2026-04-11'),
('IC4', 'INV4', 'E4', 65,  '2026-04-11'),
('IC5', 'INV5', 'E4', 149, '2026-04-11');


/* Checks */
SELECT * FROM Warehouse;
SELECT * FROM StorageLocation;
SELECT * FROM Employee;
SELECT * FROM PurchaseOrder;
SELECT * FROM GoodsReceipt;
SELECT * FROM SalesOrder;
SELECT * FROM SalesOrderLine;
SELECT * FROM Shipment;
SELECT * FROM PickLine;
SELECT * FROM Inventory;
SELECT * FROM InventoryCount;

/* 4 Query */
/* Query 1: On-time shipments by warehouse */

SELECT
    w.warehouse_id,
    w.warehouse_name,
    COUNT(s.shipment_id) AS total_shipments,
    SUM(CASE WHEN s.actual_ship_date <= so.required_ship_date THEN 1 ELSE 0 END) AS on_time_shipments,
    SUM(CASE WHEN s.actual_ship_date > so.required_ship_date THEN 1 ELSE 0 END) AS late_shipments,
    CAST(
        100.0 * SUM(CASE WHEN s.actual_ship_date <= so.required_ship_date THEN 1 ELSE 0 END)
        / COUNT(s.shipment_id)
        AS DECIMAL(5,2)
    ) AS on_time_rate_pct
FROM Shipment s
JOIN SalesOrder so ON s.sales_order_id = so.sales_order_id
JOIN Warehouse w ON s.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name
ORDER BY w.warehouse_id;

/* Query 2: Order picking accuracy by employee */

SELECT
    e.employee_id,
    e.employee_name,
    COUNT(pl.pick_id) AS total_pick_lines,
    SUM(CASE WHEN pl.picked_qty = sol.ordered_qty THEN 1 ELSE 0 END) AS correct_lines,
    SUM(CASE WHEN pl.picked_qty <> sol.ordered_qty THEN 1 ELSE 0 END) AS incorrect_lines,
    CAST(
        100.0 * SUM(CASE WHEN pl.picked_qty = sol.ordered_qty THEN 1 ELSE 0 END)
        / COUNT(pl.pick_id)
        AS DECIMAL(5,2)
    ) AS picking_accuracy_pct
FROM PickLine pl
JOIN SalesOrderLine sol ON pl.order_line_id = sol.order_line_id
JOIN Employee e ON pl.employee_id = e.employee_id
GROUP BY e.employee_id, e.employee_name
ORDER BY e.employee_id;

/* Query 3: On-time receipts from suppliers */

SELECT
    sup.supplier_id,
    sup.supplier_name,
    COUNT(gr.receipt_id) AS total_receipts,
    SUM(CASE WHEN gr.actual_receipt_date <= po.expected_receipt_date THEN 1 ELSE 0 END) AS on_time_receipts,
    SUM(CASE WHEN gr.actual_receipt_date > po.expected_receipt_date THEN 1 ELSE 0 END) AS late_receipts,
    CAST(
        100.0 * SUM(CASE WHEN gr.actual_receipt_date <= po.expected_receipt_date THEN 1 ELSE 0 END)
        / COUNT(gr.receipt_id)
        AS DECIMAL(5,2)
    ) AS on_time_receipt_rate_pct
FROM GoodsReceipt gr JOIN PurchaseOrder po ON gr.po_id = po.po_id
JOIN Supplier sup ON po.supplier_id = sup.supplier_id
GROUP BY sup.supplier_id, sup.supplier_name
ORDER BY sup.supplier_id;

/* Query 4: Inventory count accuracy by location */

SELECT
    w.warehouse_name,
    sl.location_code,
    p.product_id,
    p.product_name,
    i.on_hand_qty AS system_qty,
    ic.counted_qty,
    (ic.counted_qty - i.on_hand_qty) AS difference_qty,
    CASE
        WHEN ic.counted_qty = i.on_hand_qty THEN 'Accurate'
        ELSE 'Inaccurate'
    END AS accuracy_status
FROM Inventory i JOIN StorageLocation sl ON i.location_id = sl.location_id
JOIN Warehouse w ON sl.warehouse_id = w.warehouse_id
JOIN Product p ON i.product_id = p.product_id
JOIN InventoryCount ic ON i.inventory_id = ic.inventory_id
ORDER BY w.warehouse_name, sl.location_code, p.product_id;