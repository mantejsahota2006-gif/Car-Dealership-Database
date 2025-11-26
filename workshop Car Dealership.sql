DROP DATABASE IF EXISTS car_dealership;
CREATE DATABASE car_dealership;
USE car_dealership;


CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(50)  NOT NULL,
    address       VARCHAR(50)  NOT NULL,
    phone         VARCHAR(12)  NOT NULL
) ENGINE=InnoDB;


CREATE TABLE vehicles (
    vin          VARCHAR(17)  NOT NULL,
    year         INT          NOT NULL,
    make         VARCHAR(50)  NOT NULL,
    model        VARCHAR(50)  NOT NULL,
    body_type    VARCHAR(20)  NOT NULL,   
    color        VARCHAR(20)  NOT NULL,
    odometer     INT          NOT NULL,
    price        DECIMAL(10,2) NOT NULL,
    sold         TINYINT(1)   NOT NULL DEFAULT 0,
    PRIMARY KEY (vin)
) ENGINE=InnoDB;


CREATE TABLE inventory (
    dealership_id INT        NOT NULL,
    vin           VARCHAR(17) NOT NULL,
    PRIMARY KEY (dealership_id, vin),
    CONSTRAINT fk_inventory_dealership
        FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    CONSTRAINT fk_inventory_vehicle
        FOREIGN KEY (vin) REFERENCES vehicles(vin)
) ENGINE=InnoDB;


CREATE TABLE sales_contracts (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    vin            VARCHAR(17) NOT NULL,
    dealership_id  INT         NOT NULL,
    customer_name  VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(15)  NOT NULL,
    sale_date      DATE         NOT NULL,
    sale_price     DECIMAL(10,2) NOT NULL,
    sales_tax      DECIMAL(10,2) NOT NULL,
    total_price    DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_sales_vehicle
        FOREIGN KEY (vin) REFERENCES vehicles(vin),
    CONSTRAINT fk_sales_dealership
        FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id)
) ENGINE=InnoDB;


CREATE TABLE lease_contracts (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    vin            VARCHAR(17) NOT NULL,
    dealership_id  INT         NOT NULL,
    customer_name  VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(15)  NOT NULL,
    start_date     DATE         NOT NULL,
    end_date       DATE         NOT NULL,
    monthly_payment DECIMAL(10,2) NOT NULL,
    due_at_signing  DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_lease_vehicle
        FOREIGN KEY (vin) REFERENCES vehicles(vin),
    CONSTRAINT fk_lease_dealership
        FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id)
) ENGINE=InnoDB;


INSERT INTO dealerships (name, address, phone) VALUES
('Car World',       '123 Main St', '555-123-4567'),
('Auto Galaxy',     '456 Elm St',  '555-234-5678'),
('Budget Motors',   '789 Oak St',  '555-345-6789');

-- Vehicles
INSERT INTO vehicles (vin, year, make, model, body_type, color, odometer, price, sold) VALUES
('1HGCM82633A004352', 2019, 'Honda',    'Civic',     'sedan', 'Blue',  25000, 17995.00, 0),
('1HGFA16526L081234', 2020, 'Honda',    'Accord',    'sedan', 'Black', 15000, 22995.00, 1),
('1FAFP40412F123456', 2018, 'Ford',     'Mustang',   'coupe', 'Red',   32000, 25995.00, 0),
('2FMDK3GC4BBA12345', 2021, 'Ford',     'Escape',    'suv',   'White', 12000, 27995.00, 1),
('3GNEK18R5XG123456', 2017, 'Chevrolet','Tahoe',     'suv',   'Silver',54000, 29995.00, 0),
('JHMCM82633C012345', 2016, 'Toyota',   'Camry',     'sedan', 'Gray',  61000, 15995.00, 0),
('JTDKN3DU0F0401234', 2022, 'Toyota',   'Prius',     'hatch', 'Green',  8000, 24995.00, 1),
('WBA3A5C52CF123456', 2019, 'BMW',      '330i',      'sedan', 'Red',   30000, 34995.00, 0);


INSERT INTO inventory (dealership_id, vin) VALUES
(1, '1HGCM82633A004352'),
(1, '1HGFA16526L081234'),
(1, '3GNEK18R5XG123456');


INSERT INTO inventory (dealership_id, vin) VALUES
(2, '1FAFP40412F123456'),
(2, '2FMDK3GC4BBA12345'),
(2, 'WBA3A5C52CF123456');


INSERT INTO inventory (dealership_id, vin) VALUES
(3, 'JHMCM82633C012345'),
(3, 'JTDKN3DU0F0401234');


INSERT INTO sales_contracts (vin, dealership_id, customer_name, customer_phone, sale_date, sale_price, sales_tax, total_price) VALUES
('1HGFA16526L081234', 1, 'Emily Carter',   '555-555-0001', '2023-05-15', 21995.00, 1100.00, 23095.00),
('2FMDK3GC4BBA12345', 2, 'Michael Brown',  '555-555-0002', '2023-06-10', 26995.00, 1350.00, 28345.00),
('JTDKN3DU0F0401234', 3, 'Sarah Johnson',  '555-555-0003', '2023-07-20', 23995.00, 1200.00, 25195.00);


INSERT INTO lease_contracts (vin, dealership_id, customer_name, customer_phone, start_date, end_date, monthly_payment, due_at_signing) VALUES
('WBA3A5C52CF123456', 2, 'David Williams', '555-555-0004', '2023-08-01', '2026-08-01', 499.99, 2500.00);