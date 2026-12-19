CREATE TABLE hotel_chain(
    name VARCHAR(255) PRIMARY KEY NOT NULL,
    central_office_address VARCHAR(255) NOT NULL,
    num_of_hotels INT NOT NULL,
    email VARCHAR (255),
    phone_num VARCHAR (20)
);


-- 5 hotel chains
INSERT INTO hotel_chain
VALUES
('Andor Hotels & Resorts', '348 Travel Ave', 8 ,'john.doe@example.com', '(123) 456-7890'),
('Pickering Hotels & Resorts', '6501 Jupiter St', 8 ,'jane.smith@example.com', '(234) 567-8901'),
('Simple Hotels', '73 Front St', 8 ,'michael.jackson@example.com', '(345) 678-9012'),
('Lavish Life Collection Hotels', '89 Alderman Ave', 8 ,'emily.davis@example.com', '(456) 789-0123'),
('Westin Hotels & Resorts', '705 Database Rd', 8 ,'david.jones@example.com', '(567) 890-1234');

CREATE TABLE hotel(
    hotel_ID INT PRIMARY KEY NOT NULL,
    hotel_chain_name VARCHAR(255) NOT NULL,
    name VARCHAR(50) NOT NULL,
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    room_amnt INT NOT NULL,
    adrs VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone_num VARCHAR (14),
    manager VARCHAR(25) NOT NULL,
    FOREIGN KEY (hotel_chain_name) REFERENCES hotel_chain(name)
	ON DELETE CASCADE
	ON UPDATE CASCADE
);

-- 8 hotels in each chain
INSERT INTO hotel
VALUES
    (1, 'Andor Hotels & Resorts', 'Hotel The Pie', 4 , 6 , '160 Franklin St', 'contact1@example.com', '(899) 129-0073', 'Antonios'),
    (2, 'Andor Hotels & Resorts', 'Whale Cave Inn', 4 , 6 , '6 Sonora Ct', 'contact2@example.com', '(613) 863-4259', 'Shaila'),
    (3, 'Andor Hotels & Resorts', 'Belmond', 4 , 5 , '3309 E Miraloma Ave, Ste 109', 'contact3@example.com', '(613) 127-6534', 'Keonda'),
    (4, 'Andor Hotels & Resorts', 'Ritz-Carlton Hotel', 4 , 5 , '160 Franklin St', 'contact4@example.com', '(613) 625-2966', 'Francene'),
    (5, 'Andor Hotels & Resorts', 'The Stanley Hotel', 4 , 5 , '323 S Kingshighway St', 'contact5@example.com', '(833) 882-8152', 'Qasim'),
    (6, 'Andor Hotels & Resorts', 'Belmond', 3 , 7 , '168 SE 16th St', 'contact6@example.com', '(833) 154-0856', 'Montrel'),
    (7, 'Andor Hotels & Resorts', 'Soft Petal Hotel', 5 , 7 , '506 S Oak Ave', 'contact7@example.com', '(844) 356-6901', 'Gisella'),
    (8, 'Andor Hotels & Resorts', 'Hotel Joy Stick', 3 , 7 , '2808 S Normal Ave', 'contact8@example.com', '(833) 099-0017', 'Dilan'),

    (9, 'Pickering Hotels & Resorts', 'Belmond', 5 , 7 , '233 S Loma Linda Dr', 'contact9@example.com', '(613) 367-5023', 'Malini'),
    (10, 'Pickering Hotels & Resorts', 'Wonky Hotel', 3 , 7 , '6 Sonora Ct', 'contact10@example.com', '(613) 034-9384', 'Bianka'),
    (11, 'Pickering Hotels & Resorts', 'Antlers Hilton Hotel', 4 , 5 , '1307 W Lafayette St', 'contact11@example.com', '(613) 246-3921', 'Lauri'),
    (12, 'Pickering Hotels & Resorts', 'Hotel Jolly', 5 , 5 , '4601 Sloan St', 'contact12@example.com', '(613) 760-8234', 'Adreana'),
    (13, 'Pickering Hotels & Resorts', 'Continental Hotel and Casino', 5 , 6 , '5391 Peru St, Apt 4', 'contact13@example.com', '(613) 379-5155', 'Joscelyn'),
    (14, 'Pickering Hotels & Resorts', 'Soft Petal Hotel', 3 , 6 , '1434 W Argyle St', 'contact14@example.com', '(613) 763-1135', 'Bronson'),
    (15, 'Pickering Hotels & Resorts', 'Moss View Hotel', 3 , 5 , '124 Maple Ave', 'contact15@example.com', '(613) 347-3283', 'Danuel'),
    (16, 'Pickering Hotels & Resorts', 'Gotham Hotel', 3 , 5 , '1307 W Lafayette St', 'contact16@example.com', '(613) 091-9879', 'Ivorie'),


    (17, 'Simple Hotels', 'Farmers Daughter Hotel', 5 , 7 , '1549 Sandpiper St, Apt 55', 'contact17@example.com', '(833) 154-0856', 'Breann'),
    (18, 'Simple Hotels', 'Country Charm Hotel', 5 , 6 , '25417 E Lincoln Dr', 'contact18@example.com', '(613) 514-0403', 'Dannon'),
    (19, 'Simple Hotels', 'W Hotel', 3 , 6 , '168 SE 16th St', 'contact19@example.com', '(822) 741-9257', 'Valissa'),
    (20, 'Simple Hotels', 'Regency Hotel', 3 , 7 , '14710 Fourth St NE', 'contact20@example.com', '(613) 127-6534', 'Nyshia'),
    (21, 'Simple Hotels', 'Hotel Vitality', 4 , 6 , '8994 Alderson Ave', 'contact21@example.com', '(613) 710-7774', 'Haden'),
    (22, 'Simple Hotels', 'Antlers Hilton Hotel', 4 , 5 , '233 S Loma Linda Dr', 'contact22@example.com', '(811) 166-7456', 'Tashina'),
    (23, 'Simple Hotels', 'Hotel Bond', 5 , 5 , '40020 Milkwood Ln', 'contact23@example.com', '(855) 297-5571', 'Derica'),
    (24, 'Simple Hotels', 'Whale Cave Inn', 4 , 6 , '131 S Alpine St', 'contact24@example.com', '(613) 710-7774', 'Tanera'),

    (25, 'Lavish Life Collection Hotels', 'Belmond', 3 , 6 , '1208 E Main St', 'contact25@example.com', '(613) 625-2966', 'Shenae'),
    (26, 'Lavish Life Collection Hotels', 'Fake Hotel', 5 , 5 , '5391 Peru St, Apt 4', 'contact26@example.com', '(899) 347-3283', 'Vanessamarie'),
    (27, 'Lavish Life Collection Hotels', 'Bedrock N Roll', 5 , 5 , '294 Clarks Ferry Rd', 'contact27@example.com', '(613) 166-7456', 'Tangie'),
    (28, 'Lavish Life Collection Hotels', 'Sandy Bloom', 5 , 5 , '1354 Hancock St', 'contact28@example.com', '(811) 500-6744', 'Ruperto'),
    (29, 'Lavish Life Collection Hotels', 'Palace Hotel', 5 , 7 , '73 Main St', 'JKLUCYSHYN@GMAIL.COM', '(613) 976-7077', 'Angelito'),
    (30, 'Lavish Life Collection Hotels', 'Hotel Jolly', 3 , 6 , '1405 Wilson Dr', 'contact29@example.com', '(899) 246-3921', 'Golden'),
    (31, 'Lavish Life Collection Hotels', 'Cosmopolitan of Las Vegas', 4 , 5 , '57 Dunlap St', 'contact30@example.com', '(811) 796-7070', 'Reece'),
    (32, 'Lavish Life Collection Hotels', 'Cable Car Hotel', 5 , 6 , '8994 Alderson Ave', 'contact31@example.com', '(855) 951-3365', 'Michae'),


    (33, 'Westin Hotels & Resorts', 'Always Welcome', 3 , 5 , '5531 Cranbrook Way', 'contact32@example.com', '(613) 710-7774', 'Zakaria'),
    (34, 'Westin Hotels & Resorts', 'Newhouse Hotel', 5 , 7 , '12324 S Benck Dr, Apt 104', 'contact33@example.com', '(613) 055-1161', 'Chan'),
    (35, 'Westin Hotels & Resorts', 'El Rancho Casino', 5 , 5 , '3549 17th St', 'contact34@example.com', '(613) 932-4904', 'Leeander'),
    (36, 'Westin Hotels & Resorts', 'Always Welcome', 3 , 7 , '9664 Hilltop Rd', 'JMEYER@MANDKENGINEERING.COM', '(822) 315-1994', 'Josette'),
    (37, 'Westin Hotels & Resorts', 'Fairview Hotel', 4 , 6 , '949 Clock Tower Dr', 'contact35@example.com', '(899) 129-0073', 'Emmanuell'),
    (38, 'Westin Hotels & Resorts', 'The Welcome Mat', 4 , 6 , '172 Shaw St   12587 Aster Ct', 'contact36@example.com', '(833) 099-0017', 'Megen'),
    (39, 'Westin Hotels & Resorts', 'Hotel Joy Stick', 3 , 6 , '3550 Cedar Creek Dr', 'contact37@example.com', '(844) 763-1135', 'Asa'),
    (40, 'Westin Hotels & Resorts', 'Farmers Daughter Hotel', 3 , 6 , '2683 Griffin Ave', 'contact38@example.com', '(613) 091-9879', 'Megon');
 
 CREATE TABLE rooms(
    room_num INT NOT NULL,
    hotel_ID INT NOT NULL,
    price NUMERIC(10,3) NOT NULL,
    amenities VARCHAR(255),
    room_cpsty INT NOT NULL,
    view VARCHAR (255),
    extension VARCHAR(255) NOT NULL,
    damages VARCHAR (255),
    r_status VARCHAR(20) NOT NULL,
	CONSTRAINT unique_room_per_hotel UNIQUE (hotel_id, room_num),
    FOREIGN KEY (hotel_ID) references hotel(hotel_ID)
	 ON DELETE CASCADE
);

INSERT INTO rooms
VALUES
    (1, 1 , 1210 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'sea view', 'one extra bed, Laundry', 'Missing linens', 'Occupied'),
    (2, 1 , 4335 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'sea view', 'Spa service', 'Cracked mirror', 'Available'),
    (3, 1 , 1454 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'wifi', 'Stained or damaged carpets', 'Occupied'),
    (4, 1 , 1781 ,'TV, air condition, wifi', 4 ,'sea view', 'none', 'Vandalism on walls or furniture.', 'Occupied'),
    (5, 1 , 2613 ,'TV, air condition, wifi', 5 ,'mountain view', 'Spa service', 'Stained or damaged carpets', 'Available'),

    (1, 2 , 3859 ,'TV, air condition, fridge, wifi', 4 ,'mountain view', 'wifi', 'Broken furniture tables, lamps', 'Occupied'),
    (2, 2 , 4842 ,'TV, air condition, wifi', 3 ,'mountain view', 'one extra bed, Laundry', 'Broken bathroom fixtures', 'Occupied'),
    (3, 2 , 2325 ,'TV, air condition, wifi, Swimming pool, Parking free', 2 ,'sea view', 'Room service, air condition', 'none', 'Available'),
    (4, 2 , 4275 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'sea view', 'one extra bed', 'Damaged room amenities', 'Occupied'),
    (5, 2 , 4049 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 1 ,'sea view', 'Fitness center, parking payed', 'Vandalism on walls or furniture.', 'Available'),

    (1, 3 , 1600 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'none', 'Stained or damaged carpets', 'Available'),
    (2, 3 , 2647 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'sea view', 'Spa service', 'Malfunctioning TV', 'Occupied'),
    (3, 3 , 3378 ,'TV, air condition, wifi', 2 ,'mountain view', 'Spa service, Fitness center, parking payed', 'none', 'Occupied'),
    (4, 3 , 1078 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'sea view', 'one extra bed, Laundry', 'Missing linens', 'Available'),
    (5, 3 , 1307 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'wifi', 'none', 'Available'),

    (1, 4 , 4233 ,'TV, air condition, fridge, wifi, Fitness center', 5 ,'mountain view', 'Spa service', 'none', 'Occupied'),
    (2, 4 , 4037 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 3 ,'mountain view', 'Spa service', 'Broken furniture lamps', 'Available'),
    (3, 4 , 2341 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'sea view', 'one extra bed, free wifi', 'none', 'Available'),
    (4, 4 , 2072 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'mountain view', 'Room service, air condition', 'none', 'Occupied'),
    (5, 4 , 3185 ,'TV, air condition, wifi, Swimming pool, Parking free', 2 ,'mountain view', 'Spa service', 'Water damage leak', 'Available'),

    (1, 5 , 2672 ,'TV, air condition, wifi', 3 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'Damaged walls (e.g. holes, scratches)', 'Available'),
    (2, 5 , 1584 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'mountain view', 'none', 'Water damage leak', 'Occupied'),
    (3, 5 , 3409 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'mountain view', 'Fitness center, parking payed', 'Malfunctioning TV', 'Available'),
    (4, 5 , 4109 ,'TV, air condition, wifi, Swimming pool, Parking free', 2 ,'sea view', 'one extra bed, free wifi', 'Damaged room amenities', 'Available'),
    (5, 5 , 2138 ,'TV, air condition, wifi', 5 ,'sea view', 'one extra bed, free wifi', 'Malfunctioning TV', 'Occupied'),

    (1, 6 , 4772 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'one extra bed, Laundry', 'Damaged room amenities', 'Occupied'),
    (2, 6 , 1055 ,'TV, air condition, fridge, wifi, Fitness center', 1 ,'mountain view', 'Pet friendly policy', 'Cracked mirror', 'Occupied'),
    (3, 6 , 4673 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'sea view', 'Spa service', 'Damaged walls (e.g. holes, scratches)', 'Available'),
    (4, 6 , 4283 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'sea view', 'Pet friendly policy', 'Broken bathroom fixtures', 'Occupied'),
    (5, 6 , 3208 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 5 ,'mountain view', 'Fitness center, parking payed', 'none', 'Available'),

    (1, 7 , 2412 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'Pet friendly policy', 'Damaged room amenities', 'Available'),
    (2, 7 , 3018 ,'TV, air condition, wifi', 1 ,'mountain view', 'Pet friendly policy', 'Stained or damaged carpets', 'Available'),
    (3, 7 , 4591 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'none', 'Available'),
    (4, 7 , 2529 ,'TV, air condition, wifi, Swimming pool, Parking free', 5 ,'sea view', 'TV, Laundry service', 'Stained or damaged rugs', 'Available'),
    (5, 7 , 4245 ,'TV, air condition, fridge, wifi, Fitness center', 2 ,'sea view', 'wifi', 'Broken bathroom fixtures', 'Occupied'),

    (1, 8 , 1499 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'mountain view', 'none', 'Malfunctioning TV', 'Available'),
    (2, 8 , 1769 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'mountain view', 'Spa service, Fitness center, parking payed', 'Vandalism on walls or furniture.', 'Occupied'),
    (3, 8 , 3265 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'sea view', 'Room service, air condition', 'Water damage leak', 'Available'),
    (4, 8 , 1492 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'sea view', 'one extra bed', 'none', 'Occupied'),
    (5, 8 , 2342 ,'TV, air condition, fridge, wifi', 5 ,'mountain view', 'one extra bed', 'Malfunctioning TV', 'Occupied'),


    (1, 9 , 1368 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'sea view', 'one extra bed, Laundry', 'none', 'Available'),
    (2, 9 , 2003 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'mountain view', 'Room service, air condition', 'none', 'Available'),
    (3, 9 , 2498 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'mountain view', 'one extra bed, free wifi', 'Damaged room amenities', 'Occupied'),
    (4, 9 , 4130 ,'TV, air condition, fridge, wifi', 1 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'none', 'Available'),
    (5, 9 , 4450 ,'TV, air condition, wifi', 4 ,'sea view', 'one extra bed', 'none', 'Available'),


    (1, 10 , 4589 ,'TV, air condition, wifi', 1 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Missing linens', 'Occupied'),
    (2, 10 , 2213 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'mountain view', 'one extra bed, free wifi', 'Broken furniture lamps', 'Available'),
    (3, 10 , 2475 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'sea view', 'Handicap accessibility', 'Damaged room amenities', 'Occupied'),
    (4, 10 , 2084 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 2 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Broken furniture chairs, tables, lamps', 'Available'),
    (5, 10 , 4343 ,'TV, air condition, wifi', 5 ,'sea view', 'Pet friendly policy', 'Cracked mirror', 'Available'),


    (1, 11 , 2029 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Damaged walls (e.g. holes, scratches)', 'Available'),
    (2, 11 , 3060 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'Room service, air condition', 'Cracked mirror', 'Available'),
    (3, 11 , 2634 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'Handicap accessibility', 'Malfunctioning TV', 'Occupied'),
    (4, 11 , 2463 ,'TV, air condition, fridge, wifi', 2 ,'sea view', 'none', 'Vandalism on walls or furniture.', 'Occupied'),
    (5, 11 , 3838 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'one extra bed', 'Damaged walls (e.g. holes, scratches)', 'Occupied'),


    (1, 12 , 4353 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'sea view', 'Fitness center, parking payed', 'none', 'Available'),
    (2, 12 , 1791 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'Room service, air condition', 'Broken bathroom fixtures', 'Occupied'),
    (3, 12 , 4435 ,'TV, air condition, wifi', 2 ,'mountain view', 'none', 'none', 'Available'),
    (4, 12 , 1344 ,'TV, air condition, fridge, wifi, Fitness center', 4 ,'mountain view', 'wifi', 'Broken furniture chairs, tables, lamps', 'Occupied'),
    (5, 12 , 3980 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'Water damage leak', 'Available'),


    (1, 13 , 2113 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'mountain view', 'Handicap accessibility', 'Broken furniture lamps', 'Occupied'),
    (2, 13 , 3609 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'mountain view', 'Room service, air condition', 'none', 'Occupied'),
    (3, 13 , 3306 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Missing linens', 'Occupied'),
    (4, 13 , 1353 ,'TV, air condition, wifi', 2 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Damaged room amenities', 'Occupied'),
    (5, 13 , 3634 ,'TV, air condition, fridge, wifi, Fitness center', 1 ,'mountain view', 'Pet friendly policy', 'Broken furniture chairs, tables, lamps', 'Occupied'),

    (1, 14 , 3727 ,'TV, air condition, wifi', 2 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Malfunctioning TV', 'Occupied'),
    (2, 14 , 1707 ,'TV, air condition, wifi', 3 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Vandalism on walls or furniture.', 'Available'),
    (3, 14 , 2574 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'Handicap accessibility', 'Broken furniture tables, lamps', 'Occupied'),
    (4, 14 , 2600 ,'TV, air condition, wifi', 1 ,'mountain view', 'one extra bed', 'Broken furniture tables, lamps', 'Available'),
    (5, 14 , 4267 ,'TV, air condition, fridge, wifi', 2 ,'mountain view', 'one extra bed, Laundry', 'Water damage leak', 'Occupied'),


    (1, 15 , 1923 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'Handicap accessibility', 'Malfunctioning TV', 'Available'),
    (2, 15 , 4112 ,'TV, air condition, fridge, wifi, Fitness center', 4 ,'sea view', 'Pet friendly policy', 'Broken furniture chairs, tables, lamps', 'Available'),
    (3, 15 , 2159 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'Damaged room amenities', 'Occupied'),
    (4, 15 , 1836 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'mountain view', 'Fitness center, parking payed', 'none', 'Available'),
    (5, 15 , 1976 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'mountain view', 'Handicap accessibility', 'Malfunctioning TV', 'Occupied'),

    (1, 16 , 1973 ,'TV, air condition, fridge, wifi', 1 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Damaged room amenities', 'Occupied'),
    (2, 16 , 3574 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'TV, Laundry service', 'Broken bathroom fixtures', 'Available'),
    (3, 16 , 3466 ,'TV, air condition, wifi', 1 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Missing linens', 'Occupied'),
    (4, 16 , 4612 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'Spa service, Fitness center, parking payed', 'Water damage leak', 'Occupied'),
    (5, 16 , 4831 ,'TV, air condition, fridge, wifi, Fitness center', 1 ,'mountain view', 'Handicap accessibility', 'Missing linens', 'Occupied'),


    (1, 17 , 3509 ,'TV, air condition, fridge, wifi', 3 ,'mountain view', 'one extra bed, free wifi', 'Broken bathroom fixtures', 'Available'),
    (2, 17 , 4601 ,'TV, air condition, wifi', 1 ,'mountain view', 'Pet friendly policy', 'Stained or damaged carpets', 'Available'),
    (3, 17 , 3059 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'sea view', 'Spa service, Fitness center, parking payed', 'Broken furniture chairs, tables, lamps', 'Occupied'),
    (4, 17 , 4075 ,'TV, air condition, fridge, wifi', 3 ,'mountain view', 'Handicap accessibility', 'Water damage leak', 'Occupied'),
    (5, 17 , 4509 ,'TV, air condition, fridge, wifi', 2 ,'sea view', 'TV, Laundry service', 'Broken furniture chairs, tables, lamps', 'Available'),


    (1, 18 , 4611 ,'TV, air condition, fridge, wifi', 5 ,'sea view', 'Pet friendly policy', 'none', 'Occupied'),
    (2, 18 , 3052 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'sea view', 'wifi', 'Broken furniture lamps', 'Occupied'),
    (3, 18 , 4248 ,'TV, air condition, fridge, wifi, Fitness center', 2 ,'mountain view', 'Spa service', 'Broken furniture tables, lamps', 'Available'),
    (4, 18 , 2710 ,'TV, air condition, wifi', 3 ,'mountain view', 'Handicap accessibility', 'Broken furniture lamps', 'Available'),
    (5, 18 , 2260 ,'TV, air condition, fridge, wifi', 4 ,'sea view', 'Fitness center, parking payed', 'none', 'Occupied'),

    (1, 19 , 1183 ,'TV, air condition, wifi, Swimming pool, Parking free', 3 ,'mountain view', 'Fitness center, parking payed', 'none', 'Occupied'),
    (2, 19 , 4791 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Stained or damaged carpets', 'Available'),
    (3, 19 , 3982 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 3 ,'mountain view', 'wifi', 'Stained or damaged rugs', 'Available'),
    (4, 19 , 2993 ,'TV, air condition, fridge, wifi', 4 ,'sea view', 'Pet friendly policy', 'Damaged walls (e.g. holes, scratches)', 'Occupied'),
    (5, 19 , 1762 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'mountain view', 'none', 'Cracked mirror', 'Available'),

    (1, 20 , 3180 ,'TV, air condition, fridge, wifi', 1 ,'mountain view', 'Spa service', 'none', 'Occupied'),
    (2, 20 , 1343 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'mountain view', 'Pet friendly policy', 'Missing linens', 'Occupied'),
    (3, 20 , 2230 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'mountain view', 'Room service, air condition', 'Broken furniture lamps', 'Available'),
    (4, 20 , 2029 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'wifi', 'none', 'Available'),
    (5, 20 , 2342 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'wifi', 'none', 'Available'),

    (1, 21 , 3882 ,'TV, air condition, fridge, wifi', 2 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Broken furniture lamps', 'Available'),
    (2, 21 , 1694 ,'TV, air condition, fridge, wifi', 1 ,'mountain view', 'Fitness center, parking payed', 'Damaged room amenities', 'Occupied'),
    (3, 21 , 3817 ,'TV, air condition, wifi', 4 ,'sea view', 'Pet friendly policy', 'none', 'Available'),
    (4, 21 , 4978 ,'TV, air condition, fridge, wifi', 5 ,'sea view', 'Spa service', 'Water damage leak', 'Occupied'),
    (5, 21 , 1953 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'one extra bed, free wifi', 'Stained or damaged carpets', 'Available'),

    (1, 22 , 3087 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 3 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Broken furniture chairs, tables, lamps', 'Available'),
    (2, 22 , 3412 ,'TV, air condition, wifi', 4 ,'sea view', 'one extra bed', 'Stained or damaged carpets', 'Occupied'),
    (3, 22 , 2517 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 2 ,'sea view', 'one extra bed', 'Stained or damaged rugs', 'Available'),
    (4, 22 , 2491 ,'TV, air condition, fridge, wifi', 5 ,'mountain view', 'one extra bed', 'Water damage leak', 'Available'),
    (5, 22 , 1722 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'mountain view', 'Spa service', 'Broken furniture chairs, tables, lamps', 'Available'),

    (1, 23 , 3977 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'mountain view', 'TV, Laundry service', 'none', 'Available'),
    (2, 23 , 2946 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'sea view', 'Spa service, Fitness center, parking payed', 'Stained or damaged rugs', 'Occupied'),
    (3, 23 , 2392 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Broken furniture lamps', 'Occupied'),
    (4, 23 , 4980 ,'TV, air condition, wifi', 5 ,'sea view', 'Handicap accessibility', 'none', 'Available'),
    (5, 23 , 1493 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 2 ,'mountain view', 'one extra bed, Laundry', 'Missing linens', 'Available'),

    (1, 24 , 2058 ,'TV, air condition, fridge, wifi', 5 ,'sea view', 'Pet friendly policy', 'none', 'Available'),
    (2, 24 , 3323 ,'TV, air condition, fridge, wifi, Fitness center', 1 ,'mountain view', 'Pet friendly policy', 'Cracked mirror', 'Occupied'),
    (3, 24 , 4219 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 3 ,'mountain view', 'none', 'Broken furniture chairs, tables, lamps', 'Occupied'),
    (4, 24 , 2724 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'none', 'Available'),
    (5, 24 , 3909 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'sea view', 'wifi', 'Broken bathroom fixtures', 'Available'),

    (1, 25 , 4508 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 5 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Broken furniture tables, lamps', 'Occupied'),
    (2, 25 , 1687 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'sea view', 'none', 'Broken furniture lamps', 'Occupied'),
    (3, 25 , 4455 ,'TV, air condition, fridge, wifi', 3 ,'sea view', 'one extra bed, Laundry', 'Broken furniture lamps', 'Available'),
    (4, 25 , 2529 ,'TV, air condition, wifi', 2 ,'sea view', 'none', 'none', 'Available'),
    (5, 25 , 1768 ,'TV, air condition, fridge, wifi, Fitness center', 1 ,'sea view', 'wifi', 'none', 'Available'),

    (1, 26 , 4320 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'sea view', 'Handicap accessibility', 'Damaged room amenities', 'Occupied'),
    (2, 26 , 1868 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Missing linens', 'Occupied'),
    (3, 26 , 2285 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'sea view', 'one extra bed, Laundry', 'Vandalism on walls or furniture.', 'Available'),
    (4, 26 , 2847 ,'TV, air condition, fridge, wifi, Fitness center', 5 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Water damage leak', 'Available'),
    (5, 26 , 1988 ,'TV, air condition, wifi', 4 ,'mountain view', 'TV, Laundry service', 'Stained or damaged rugs', 'Available'),

    (1, 27 , 3260 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 2 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Missing linens', 'Occupied'),
    (2, 27 , 1682 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'mountain view', 'Pet friendly policy', 'Vandalism on walls or furniture.', 'Occupied'),
    (3, 27 , 3891 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 3 ,'mountain view', 'Spa service', 'Missing linens', 'Occupied'),
    (4, 27 , 2345 ,'TV, air condition, wifi, Swimming pool, Parking free', 5 ,'sea view', 'Spa service, Fitness center, parking payed', 'Broken furniture chairs, tables, lamps', 'Occupied'),
    (5, 27 , 2955 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'mountain view', 'TV, Laundry service', 'Vandalism on walls or furniture.', 'Occupied'),

    (1, 28 , 4808 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'mountain view', 'one extra bed, Laundry', 'Stained or damaged carpets', 'Available'),
    (2, 28 , 2477 ,'TV, air condition, wifi, Swimming pool, Parking free', 4 ,'sea view', 'Handicap accessibility', 'Water damage leak', 'Available'),
    (3, 28 , 4893 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Broken furniture lamps', 'Occupied'),
    (4, 28 , 3231 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'sea view', 'none', 'Damaged room amenities', 'Occupied'),
    (5, 28 , 4776 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'mountain view', 'TV, Laundry service', 'Water damage leak', 'Available'),

    (1, 29 , 3398 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 5 ,'mountain view', 'Spa service, Fitness center, parking payed', 'Malfunctioning TV', 'Occupied'),
    (2, 29 , 3994 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'one extra bed, free wifi', 'none', 'Available'),
    (3, 29 , 3687 ,'TV, air condition, wifi, Swimming pool, Parking free', 2 ,'sea view', 'Pet friendly policy', 'none', 'Available'),
    (4, 29 , 3479 ,'TV, air condition, fridge, wifi, Fitness center', 4 ,'sea view', 'Spa service', 'Water damage leak', 'Occupied'),
    (5, 29 , 2008 ,'TV, air condition, fridge, wifi', 1 ,'sea view', 'TV, WiFi, Handicap accessibility', 'none', 'Available'),

    (1, 30 , 3760 ,'TV, air condition, wifi', 1 ,'sea view', 'one extra bed, Laundry', 'Broken furniture tables, lamps', 'Available'),
    (2, 30 , 2490 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'mountain view', 'Pet friendly policy', 'none', 'Available'),
    (3, 30 , 3818 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Malfunctioning TV', 'Occupied'),
    (4, 30 , 2512 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'sea view', 'one extra bed, free wifi', 'Malfunctioning TV', 'Occupied'),
    (5, 30 , 3437 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 3 ,'mountain view', 'wifi', 'Vandalism on walls or furniture.', 'Occupied'),

    (1, 31 , 4276 ,'TV, air condition, fridge, wifi', 5 ,'sea view', 'one extra bed, Laundry', 'Malfunctioning TV', 'Occupied'),
    (2, 31 , 2373 ,'TV, air condition, wifi', 2 ,'sea view', 'wifi', 'none', 'Occupied'),
    (3, 31 , 2486 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'Stained or damaged rugs', 'Available'),
    (4, 31 , 3637 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 1 ,'mountain view', 'one extra bed, Laundry', 'none', 'Occupied'),
    (5, 31 , 4342 ,'TV, air condition, wifi', 4 ,'mountain view', 'Pet friendly policy', 'none', 'Occupied'),

    (1, 32 , 3238 ,'TV, air condition, fridge, wifi', 2 ,'mountain view', 'Fitness center, parking payed', 'none', 'Available'),
    (2, 32 , 4432 ,'TV, air condition, wifi, Swimming pool, Parking free', 1 ,'sea view', 'one extra bed, free wifi', 'Broken bathroom fixtures', 'Available'),
    (3, 32 , 3168 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 5 ,'mountain view', 'Pet friendly policy', 'Damaged walls (e.g. holes, scratches)', 'Available'),
    (4, 32 , 4787 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 3 ,'sea view', 'none', 'none', 'Available'),
    (5, 32 , 3487 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'sea view', 'TV, Laundry service', 'Broken furniture tables, lamps', 'Available'),

    (1, 33 , 3476 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'sea view', 'Spa service, Fitness center, parking payed', 'Vandalism on walls or furniture.', 'Available'),
    (2, 33 , 2689 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'Handicap accessibility', 'Stained or damaged carpets', 'Occupied'),
    (3, 33 , 3116 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 2 ,'sea view', 'one extra bed, free wifi', 'Broken furniture lamps', 'Occupied'),
    (4, 33 , 3792 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'sea view', 'Handicap accessibility', 'Damaged room amenities', 'Available'),
    (5, 33 , 1801 ,'TV, air condition, fridge, wifi', 3 ,'sea view', 'Fitness center, parking payed', 'none', 'Available'),

    (1, 34 , 4883 ,'TV, air condition, fridge, wifi', 5 ,'sea view', 'Fitness center, parking payed', 'Stained or damaged carpets', 'Occupied'),
    (2, 34 , 2225 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 4 ,'sea view', 'one extra bed, Laundry', 'Cracked mirror', 'Occupied'),
    (3, 34 , 3345 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'mountain view', 'one extra bed', 'none', 'Occupied'),
    (4, 34 , 1515 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'sea view', 'Spa service', 'none', 'Occupied'),
    (5, 34 , 4200 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'sea view', 'one extra bed, free wifi', 'Damaged room amenities', 'Available'),

    (1, 35 , 2972 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'mountain view', 'wifi', 'none', 'Available'),
    (2, 35 , 3432 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'mountain view', 'TV, WiFi, Handicap accessibility', 'Cracked mirror', 'Occupied'),
    (3, 35 , 3778 ,'TV, air condition, fridge, wifi', 2 ,'sea view', 'Pet friendly policy, Handicap accessibility', 'Broken bathroom fixtures', 'Occupied'),
    (4, 35 , 2599 ,'TV, air condition, fridge, wifi, Fitness center', 5 ,'sea view', 'Handicap accessibility', 'none', 'Occupied'),
    (5, 35 , 1651 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'sea view', 'one extra bed, Laundry', 'Water damage leak', 'Occupied'),

    (1, 36 , 1035 ,'TV, air condition, wifi, Swimming pool, Parking free', 5 ,'mountain view', 'TV, Laundry service', 'Missing linens', 'Occupied'),
    (2, 36 , 4152 ,'TV, air condition, fridge, wifi, Fitness center', 4 ,'mountain view', 'TV, Laundry service', 'Missing linens', 'Occupied'),
    (3, 36 , 3049 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'wifi', 'Malfunctioning TV', 'Available'),
    (4, 36 , 2790 ,'TV, air condition, fridge, wifi', 1 ,'mountain view', 'Room service, air condition', 'Vandalism on walls or furniture.', 'Occupied'),
    (5, 36 , 4161 ,'TV, air condition, fridge, wifi, Fitness center', 2 ,'mountain view', 'Pet friendly policy', 'Broken furniture tables, lamps', 'Occupied'),

    (1, 37 , 3385 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'sea view', 'one extra bed, Laundry', 'Broken furniture chairs, tables, lamps', 'Available'),
    (2, 37 , 4945 ,'TV, air condition, wifi, Swimming pool, Parking free', 4 ,'sea view', 'Fitness center, parking payed', 'none', 'Available'),
    (3, 37 , 4440 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 1 ,'sea view', 'TV, Laundry service', 'Damaged walls (e.g. holes, scratches)', 'Available'),
    (4, 37 , 4216 ,'TV, air condition, wifi', 1 ,'mountain view', 'one extra bed, free wifi', 'Broken bathroom fixtures', 'Available'),
    (5, 37 , 2462 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 5 ,'mountain view', 'Spa service', 'Malfunctioning TV', 'Available'),

    (1, 38 , 1189 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'Spa service, Fitness center, parking payed', 'Damaged room amenities', 'Occupied'),
    (2, 38 , 3677 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 1 ,'sea view', 'Handicap accessibility', 'none', 'Available'),
    (3, 38 , 2286 ,'TV, air condition, wifi, Swimming pool, Pet friendly options', 2 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Water damage leak', 'Available'),
    (4, 38 , 1629 ,'TV, air condition, fridge, wifi, Fitness center', 4 ,'mountain view', 'Spa service, Fitness center, parking payed', 'Water damage leak', 'Available'),
    (5, 38 , 4707 ,'TV, air condition, fridge, wifi', 5 ,'mountain view', 'Pet friendly policy, Handicap accessibility', 'Cracked mirror', 'Occupied'),

    (1, 39 , 4817 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 4 ,'sea view', 'Pet friendly policy', 'Broken furniture chairs, tables, lamps', 'Occupied'),
    (2, 39 , 3857 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 5 ,'sea view', 'one extra bed, Laundry', 'none', 'Available'),
    (3, 39 , 3504 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'none', 'Broken bathroom fixtures', 'Available'),
    (4, 39 , 2052 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'sea view', 'TV, WiFi, Handicap accessibility', 'Water damage leak', 'Occupied'),
    (5, 39 , 3007 ,'TV, air condition, wifi, Swimming pool, Parking free', 2 ,'sea view', 'none', 'Malfunctioning TV', 'Available'),

    (1, 40 , 1946 ,'TV, air condition, fridge, wifi, Fitness center', 3 ,'mountain view', 'none', 'none', 'Available'),
    (2, 40 , 3466 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 4 ,'mountain view', 'Pet friendly policy', 'Vandalism on walls or furniture.', 'Available'),
    (3, 40 , 2532 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 2 ,'mountain view', 'one extra bed, Laundry', 'Stained or damaged rugs', 'Available'),
    (4, 40 , 4416 ,'TV, air condition, fridge, wifi, Fitness center', 5 ,'mountain view', 'TV, Laundry service', 'Water damage leak', 'Occupied'),
    (5, 40 , 4263 ,'TV, air condition, wifi, 24-hour front desk, Parking free', 1 ,'sea view', 'Handicap accessibility', 'Stained or damaged carpets', 'Available');

CREATE TABLE customers (
    customer_ID SERIAL PRIMARY KEY NOT NULL,
    full_name VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    sin INT NOT NULL,
    booking_date VARCHAR(20) NOT NULL
);

TRUNCATE TABLE customers;

INSERT INTO customers(full_name, address, sin, booking_date)
VALUES
('Emma Stone', '729 Goebel Ave', 24112078 ,'07-05-2034'),
('Leonardo DiCaprio', '61 Carlton Ave', 19041902 ,'15-08-2065'),
('Jennifer Lawrence', '1415 McDowell Rd', 1112004 ,'15-01-2055'),
('Brad Pitt', '1415 McDowell Rd', 7112034 ,'25-09-2096'),
('Angelina Jolie', '614 W Moyamensing Ave', 16092065 ,'02-09-2029'),
('Tom Hanks', '233 S Loma Linda Dr', 18022024 ,'08-07-2066'),
('Meryl Streep', '5531 Cranbrook Way', 11072078 ,'09-04-1992'),
('Will Smith', '3309 E Miraloma Ave, Ste 109', 3092019 ,'06-12-1902'),
('Charlize Theron', '3309 E Miraloma Ave, Ste 109', 9101986 ,'20-02-2059'),
('Chris Hemsworth', '4634 Waterwood Pass Dr', 29102072 ,'12-01-1994');



CREATE TABLE employees (
    employee_ID SERIAL PRIMARY KEY NOT NULL,
    hotel_ID INT,
    full_name VARCHAR(30) NOT NULL,
    address VARCHAR(255),
    sin INT NOT NULL,
    role VARCHAR(50) NOT NULL,
    FOREIGN KEY (hotel_ID) references hotel(hotel_ID)
	ON DELETE SET NULL
);

INSERT INTO employees(hotel_ID, full_name, address, sin, role)
VALUES
/* Various employees for some hotels */
(1, 'George Washington', '123 Main St', 987654321, 'Spa Manager'),
(2, 'John Adams', '456 Elm St', 123478789, 'Front Desk Clerk'),
(3, 'Thomas Jefferson', '789 Oak St', 234127890, 'Housekeeping Supervisor'),
(4, 'James Madison', '321 Maple Ave', 345778901, 'Concierge'),
(5, 'James Monroe', '654 Pine St', 456799012, 'Bellhop'),
(6, 'John Quincy Adams', '987 Birch Ave', 560890123, 'Chef'),
(7, 'Andrew Jackson', '147 Cedar St', 678907234, 'Bartender'),
(8, 'Martin Van Buren', '258 Spruce Ave', 784912345, 'Waiter'),
(9, 'William Henry Harrison', '369 Willow St', 892823456, 'Security Guard'),
(10, 'John Tyler', '753 Cherry St', 901289567, 'Housekeeping Staff'),
(11, 'James K. Polk', '852 Walnut Ave', 139876543, 'Event Coordinator'),
(12, 'Zachary Taylor', '963 Elm St', 210597654, 'Maintenance Technician'),
(13, 'Millard Fillmore', '159 Oak Ave', 390098765, 'Room Service Attendant'),
(14, 'Franklin Pierce', '357 Maple St', 432684876, 'Valet'),
(15, 'James Buchanan', '951 Pine Ave', 543220987, 'Reservation Clerk'),

/* Manager for each hotel*/
(1, 'Sir John A. Macdonald', '123 Main St', 987624321, 'Manager'),
(2, 'Alexander Mackenzie', '456 Elm St', 122456789, 'Manager'),
(3, 'Sir John Abbott', '789 Oak St', 234566890, 'Manager'),
(4, 'Sir John Thompson', '321 Maple Ave', 346678901, 'Manager'),
(5, 'Sir Mackenzie Bowell', '654 Pine St', 406789012, 'Manager'),
(6, 'Sir Charles Tupper', '987 Birch Ave', 507890123, 'Manager'),
(7, 'Sir Wilfrid Laurier', '147 Cedar St', 638901234, 'Manager'),
(8, 'Sir Robert Borden', '258 Spruce Ave', 789052345, 'Manager'),
(9, 'Arthur Meighen', '369 Willow St', 890123453, 'Manager'),
(10, 'William Lyon Mackenzie King', '753 Cherry St', 901234567, 'Manager'),
(11, 'R.B. Bennett', '852 Walnut Ave', 109876543, 'Manager'),
(12, 'Louis St. Laurent', '963 Elm St', 210989654, 'Manager'),
(13, 'John Diefenbaker', '159 Oak Ave', 321090765, 'Manager'),
(14, 'Lester B. Pearson', '357 Maple St', 432609876, 'Manager'),
(15, 'Pierre Trudeau', '951 Pine Ave', 543210887, 'Manager'),
(16, 'Joe Clark', '753 Cedar St', 654323098, 'Manager'),
(17, 'John Turner', '258 Birch St', 765532109, 'Manager'),
(18, 'Brian Mulroney', '357 Willow Ave', 896543210, 'Manager'),
(19, 'Kim Campbell', '951 Cherry St', 987004321, 'Manager'),
(20, 'Jean Chrétien', '654 Spruce Ave', 878543210, 'Manager'),
(21, 'Paul Martin', '369 Oak St', 765432108, 'Manager'),
(22, 'Stephen Harper', '852 Elm Ave', 654671098, 'Manager'),
(23, 'Justin Trudeau', '147 Pine St', 543450987, 'Manager'),
(24, 'Alexander Mackenzie', '123 Maple Ave', 452109876, 'Manager'),
(25, 'Arthur Meighen', '456 Willow St', 321095465, 'Manager'),
(26, 'R.B. Bennett', '789 Cherry Ave', 210987894, 'Manager'),
(27, 'John Diefenbaker', '321 Spruce St', 109836543, 'Manager'),
(28, 'Lester B. Pearson', '654 Oak Ave', 987651321, 'Manager'),
(29, 'Pierre Trudeau', '987 Pine St', 876543211, 'Manager'),
(30, 'Joe Clark', '147 Birch Ave', 765467809, 'Manager'),
(31, 'John Turner', '258 Cedar St', 654328098, 'Manager'),
(32, 'Brian Mulroney', '369 Elm Ave', 543810987, 'Manager'),
(33, 'Kim Campbell', '753 Cherry St', 432909876, 'Manager'),
(34, 'Jean Chrétien', '852 Spruce Ave', 331098765, 'Manager'),
(35, 'Paul Martin', '963 Willow St', 210927654, 'Manager'),
(36, 'Stephen Harper', '159 Oak St', 109866543, 'Manager'),
(37, 'Justin Trudeau', '357 Maple Ave', 977654321, 'Manager'),
(38, 'Alexander Mackenzie', '951 Pine St', 896543210, 'Manager'),
(39, 'Arthur Meighen', '654 Cedar Ave', 765482109, 'Manager'),
(40, 'R.B. Bennett', '789 Birch St', 654321038, 'Manager');


CREATE TABLE archives (
    customer_ID SERIAL NOT NULL ,
    employee_ID SERIAL,
    room_num INT NOT NULL,
    hotel_id INT NOT NULL,
    check_in VARCHAR(10),
    start_date VARCHAR(10),
    end_date VARCHAR(10),
    FOREIGN KEY (customer_ID) references customers (customer_ID),
    FOREIGN KEY (employee_ID) references employees (employee_ID)ON DELETE SET NULL,
    FOREIGN KEY (hotel_id,room_num) references rooms(hotel_id,room_num)
);

INSERT INTO archives(room_num,hotel_id,check_in, start_date, end_date)
VALUES

(1, 16, 'booking', '05-06-2000', '10-06-2000'),
(3, 38, 'booking', '18-09-2030', '25-09-2030'),
(5, 5, 'booking', '12-11-1980', '15-11-1980'),
(2, 13, 'booking', '22-07-2045', '25-07-2045'),
(1, 5, 'renting', '03-04-1975', '09-04-1975'),
(3, 40, 'renting', '01-01-1925', '10-01-1925'),
(4, 25, 'renting', '10-03-2050', '18-03-2050'),
(5, 20, 'booking', '28-06-1995', '01-07-1995'),
(4, 7, 'renting', '21-10-2090', '24-10-2090'),
(2, 19, 'booking', '15-08-1988', '25-08-1988');

 
/* Indexes: */
/* This index can be used by customers (users) to efficiently find all rooms currently available */
/* Also, employees can use this index to find all rooms currently booked/occupied. */
create index room_status on rooms(r_status);

/* This index is intended for efficiently locating the information of a specific customer. */
/* Employees can use it to pull up the profile of a customer */
create index customerID_index on customers(customer_ID);

/* This index locates the information of a specific employee given the ID number. */
/* Managers can use it to pull up the profile of an employee and check their roles and hotel assignments. */
create index employeeID_index on employees(employee_ID);

/* This index locates the information of all hotels in a given location or area. */
/* This index is intended mostly for users so they can see all hotels in a required town/city, province, or street. */
create index hotelarea_index on hotel(adrs);

/* This index locates the information of all hotels of a rating category, allowing users to efficiently find all hotels of a desired rating.  */
create index rating_index on hotel(rating);

/* Views: */
/* 1) Number of rooms available per area */
create view rooms_avail as
		select count (*)
		from rooms, hotel
		where r_status = 'Available'
group by adrs in (select adrs
			from hotel);     
/* group by area could be more defined…*/
			 
/* 2) Capacity of all rooms in a specific hotel */
CREATE VIEW capacity AS
    SELECT hotel_ID, room_cpsty
    FROM rooms
    GROUP BY hotel_ID, room_cpsty;


/* Queries (Part 8) */
/* See available rooms with various criteria */
select *
	from rooms
	where r_status = 'Available';

select *
	from rooms
	where r_status = 'Available'
	and hotel_ID = 1; /* can alter hotel_ID to any room attribute (ie amenities, capacity, view_type) */

select * 
	from rooms
	where r_status = 'Available'
	and price between 1000 and 2000; /* search for room with a min and max price parameter */

/* search by hotel chain */
select *
	from rooms
	where r_status = 'Available'
	and hotel_ID in (select hotel_ID
			 from hotel
			 where hotel_chain_name = 'Westin Hotels & Resorts');

/* search by hotel category */
select *
	from rooms
	where r_status = 'Available'
	and hotel_ID in (select hotel_ID
			 from hotel
			 where rating between 3 and 5);

/* Say a hotel chain decides to rebrand and change their name (the primary key) */
UPDATE hotel_chain
SET name = 'Durham Hotels & Resorts'
WHERE name = 'Pickering Hotels & Resorts';
/* The UPDATE CASCADE integrity constraint on hotel causes the tuples to update with the new hotel_chain_name */
SELECT hotel_chain_name
FROM hotel;
/* Now the above query no longer contains instances of 'Pickering Hotels & Resorts' - they have been replaced with 'Durham Hotels & Resorts' */

/* Triggers */

/* When a new room is add to a hotel, damages are automatically set to 'none'. and the status is set to 'available' */
CREATE OR REPLACE FUNCTION set_defaults()
RETURNS TRIGGER AS $$
BEGIN
    NEW.damages := 'none';
    NEW.r_status := 'available';
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER new_room
BEFORE INSERT ON rooms
FOR EACH ROW
EXECUTE FUNCTION set_defaults();

--shows off first trigger
INSERT INTO rooms (room_num, hotel_ID,price, amenities,room_cpsty, view, extension)
VALUES (6, 2 , 1210 ,'TV, air condition, wifi, Lounge, Non smoking rooms', 1 ,'sea view', 'one extra bed, Laundry');

Select * from rooms where room_num=6 and hotel_ID=2;

/* In the event a user attempts to delete a record from the archives */
CREATE FUNCTION prevent_archive_deletion()
RETURNS TRIGGER AS
$$
BEGIN
    RAISE EXCEPTION 'Deletion of rows from the archives table is not allowed';
END;
$$
LANGUAGE plpgsql;

CREATE TRIGGER prevent_archive_deletion_trigger
BEFORE DELETE ON archives
FOR EACH ROW
EXECUTE FUNCTION prevent_archive_deletion();

--shows off second trigger
delete from archives where room_num=1 and hotel_ID=16;
