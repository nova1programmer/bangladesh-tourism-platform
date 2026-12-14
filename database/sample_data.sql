
USE bangladesh_tourism_db;

-- Insert Division Data
INSERT INTO division (division_name) VALUES
('Dhaka'),
('Chattogram'),
('Rajshahi'),
('Khulna'),
('Barishal'),
('Sylhet'),
('Rangpur'),
('Mymensingh');

-- Insert Sample District Data
INSERT INTO district (division_id, district_name) VALUES
(1, 'Dhaka'),
(1, 'Gazipur'),
(1, 'Narayanganj'),
(2, 'Cumilla'),
(2, 'Chattogram'),
(2, 'Cox''s Bazar'),
(3, 'Rajshahi'),
(4, 'Khulna'),
(5, 'Barishal'),
(6, 'Sylhet'),
(7, 'Rangpur'),
(8, 'Mymensingh');

-- Insert Destination Data
INSERT INTO destination
(destination_name, description, destination_type, address, entry_fee)
VALUES
('Cox''s Bazar Sea Beach', 'A famous sea beach in Bangladesh.', 'Beach', 'Cox''s Bazar', 0.00),
('Sajek Valley', 'A beautiful hill destination.', 'Hill', 'Rangamati', 0.00),
('Sundarbans', 'The largest mangrove forest.', 'Forest', 'Southwestern Bangladesh', 0.00),
('Ratargul Swamp Forest', 'A freshwater swamp forest.', 'Forest', 'Gowainghat, Sylhet', 0.00),
('Lalbagh Fort', 'A historical Mughal fort.', 'Historical', 'Old Dhaka', 20.00);
-- Additional Districts

INSERT INTO district (division_id, district_name) VALUES
(2, 'Rangamati'),
(4, 'Bagerhat'),
(4, 'Satkhira');


-- Destination-District Mapping

INSERT INTO destination_district (destination_id, district_id)
SELECT dest.destination_id, dist.district_id
FROM destination AS dest
JOIN district AS dist
ON (
    (dest.destination_name = 'Cox''s Bazar Sea Beach'
        AND dist.district_name = 'Cox''s Bazar')
    OR
    (dest.destination_name = 'Sajek Valley'
        AND dist.district_name = 'Rangamati')
    OR
    (dest.destination_name = 'Sundarbans'
        AND dist.district_name IN ('Bagerhat', 'Khulna', 'Satkhira'))
    OR
    (dest.destination_name = 'Ratargul Swamp Forest'
        AND dist.district_name = 'Sylhet')
    OR
    (dest.destination_name = 'Lalbagh Fort'
        AND dist.district_name = 'Dhaka')
);
