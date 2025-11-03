CREATE DATABASE traveler_trip;
use traveler_trip;

CREATE TABLE destination(
    destination_id INT PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100));
    
CREATE TABLE traveler(
    traveler_id INT PRIMARY KEY,
    name VARCHAR(100),
    last_name VARCHAR(100),
    age int,
    gender VARCHAR(50),
    nationality VARCHAR(50));
    
    CREATE TABLE transportation(
    transportation_type_id INT PRIMARY KEY,
    transportation_type_name VARCHAR(100));
    
	CREATE TABLE accommodation(
    accommodation_type_id INT PRIMARY KEY,
    accommodation_type_name VARCHAR(100));
    
    
    CREATE TABLE trip(
    trip_id INT PRIMARY KEY,
    start_date DATE,
    end_date DATE,
    duration INT,
    accommodation_cost INT,
    transportation_cost INT,
    destination_id INT, 
    FOREIGN KEY (destination_id) REFERENCES destination(destination_id),
	traveler_id INT,
    FOREIGN KEY (traveler_id) REFERENCES traveler(traveler_id), 
    transportation_type_id INT,
    FOREIGN KEY (transportation_type_id) REFERENCES transportation(transportation_type_id), 
    accommodation_type_id INT,
    FOREIGN KEY (accommodation_type_id) REFERENCES accommodation(accommodation_type_id));
    
    
    