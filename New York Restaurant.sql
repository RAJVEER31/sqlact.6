CREATE TABLE Restaurants (
    id VARCHAR(10) PRIMARY KEY NOT NULL,
    name VARCHAR(255),
    neighborhood VARCHAR(255),
    cuisine_type VARCHAR(255),
    price_range VARCHAR(10),
    review_rating FLOAT,
    health_grade VARCHAR(10)
);
INSERT INTO Restaurants (id, name, neighborhood, cuisine_type, price_range, review_rating, health_grade) VALUES
('I', 'Joe s Pizza', 'Greenwich Village', 'Italian', '$', 4.5, 'A'),
('II', 'Szechuan Delight', 'Chinatown', 'Chinese', '$$', 4.0, 'B'),
('III', 'La Bella Pasta', 'Little Italy', 'Italian', '$$$', 4.8, 'A'),
('IV', 'Curry House', 'Midtown', 'Indian', '$$', 3.5, 'C'),
('V', 'Taco Fiesta', 'Downtown', 'Mexican', '$', 4.2, ''),
('VI', 'Sushi World', 'Midtown', 'Japanese', '$$$', 4.7, 'A'),
('VII', 'Candy s Diner', 'Brooklyn', 'American', '$$', 4.1, ''),
('VIII', 'Pasta Palace', 'Greenwich Village', 'Italian', '$$$$', 4.9, 'A'),
('IX', 'Dim Sum Express', 'Chinatown', 'Chinese', '$$', 3.8, ''),
('X', 'Burger Joint', 'Downtown', 'American', '$$', 4.3, '');
--1)What are the distinct neighborhoods in the dataset?
SELECT DISTINCT neighborhood FROM Restaurants;
--2)What are the distinct cuisine types?
SELECT DISTINCT cuisine_type FROM Restaurants;
--3)Suppose we would like some Chinese takeout. What are our options?
SELECT name FROM Restaurants WHERE cuisine_type = 'Chinese';
--4)Return all the restaurants with reviews of 4 and above.
SELECT * FROM Restaurants WHERE review_rating >= 4;
--5)Suppose Abbi and Ilana want to have dinner. Return all the restaurants that are Italian and $$$.
SELECT name FROM Restaurants WHERE cuisine_type = 'Italian' AND price_range = '$$$';
--6)If you want to find Italian restaurants with exactly three dollar signs:
SELECT name FROM Restaurants WHERE cuisine_type = 'Italian' AND price_range = '$$$';
--7)Your coworker Trey can’t remember the exact name of a restaurant he went to but he knows it contains the word ‘Candy’ in it. Can you find it for him using a query?
SELECT name FROM Restaurants WHERE name LIKE '%Candy%';
--8)Let’s order delivery to the house! Find all the close-by spots in Midtown, Downtown or Chinatown
SELECT name FROM Restaurants WHERE neighborhood IN ('Midtown', 'Downtown', 'Chinatown');
--9)Find all the health grade pending restaurants (empty values).
SELECT name FROM Restaurants WHERE health_grade = '';
--10)Create a Top 4 Restaurants Ranking based on reviews
SELECT name, review_rating FROM Restaurants ORDER BY review_rating DESC LIMIT 4;