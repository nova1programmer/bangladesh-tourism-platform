
CREATE DATABASE IF NOT EXISTS bangladesh_tourism_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE bangladesh_tourism_db;

-- 1. Division Table
CREATE TABLE division (
    division_id INT AUTO_INCREMENT PRIMARY KEY,
    division_name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. District Table
CREATE TABLE district (
    district_id INT AUTO_INCREMENT PRIMARY KEY,
    division_id INT NOT NULL,
    district_name VARCHAR(100) NOT NULL,

    CONSTRAINT fk_district_division
    FOREIGN KEY (division_id)
    REFERENCES division(division_id),

    UNIQUE (division_id, district_name)
);

-- 3. Destination Table
CREATE TABLE destination (
    destination_id INT AUTO_INCREMENT PRIMARY KEY,
    destination_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    destination_type VARCHAR(50) NOT NULL,
    address VARCHAR(255),
    entry_fee DECIMAL(10,2),
    status VARCHAR(20) NOT NULL DEFAULT 'Active'
);
-- Table 4: Destination-District Relationship

CREATE TABLE destination_district (
    destination_id INT NOT NULL,
    district_id INT NOT NULL,
    PRIMARY KEY (destination_id, district_id),

    CONSTRAINT fk_dd_destination
    FOREIGN KEY (destination_id)
    REFERENCES destination(destination_id),

    CONSTRAINT fk_dd_district
    FOREIGN KEY (district_id)
    REFERENCES district(district_id)
);
