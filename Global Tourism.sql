CREATE TABLE tourism (
trip_id	VARCHAR(255),
year VARCHAR(255),
month VARCHAR(255),	
season VARCHAR(255),	
origin_country VARCHAR(255),
destination_country VARCHAR(255),
travel_purpose VARCHAR(255),
traveler_type VARCHAR(255),
num_travelers VARCHAR(255),
duration_nights VARCHAR(255),
transport_mode VARCHAR(255),
accommodation_type VARCHAR(255),
visa_type	VARCHAR(255),
booking_channel VARCHAR(255),
advance_booking_days VARCHAR(255),
budget_per_person_usd VARCHAR(255),
total_trip_spend_usd VARCHAR(255),
restaurant_spend_per_day_usd VARCHAR(255),
attractions_visited	VARCHAR(255),
local_transport_used VARCHAR(255),
travel_insurance VARCHAR(255),	
repeat_visitor VARCHAR(255),
overall_satisfaction VARCHAR(255),
trip_rating	 VARCHAR(255),
safety_perception VARCHAR(255),
language_barrier VARCHAR(255),
wifi_satisfaction VARCHAR(255),
would_recommend	VARCHAR(255),
social_media_shared VARCHAR(255),
eco_friendly_choices VARCHAR(255),
carbon_footprint_kg_co2	VARCHAR(255),
currency_satisfaction VARCHAR(255),
health_safety_compliance VARCHAR(255)
);



SELECT * FROM tourism;


-- SQL SELECT DISTINCT STATEMENT.
SELECT DISTINCT trip_id	FROM tourism;


-- SQL WHERE STATEMENT.
SELECT * FROM tourism
WHERE destination_country = 'Switzerland';


-- SQL ORDER BY STATEMENT.
SELECT * FROM tourism
ORDER BY duration_nights;

SELECT * FROM tourism 
ORDER BY  duration_nights DESC;


-- Q1) Count total trips by travel purpose.
SELECT travel_purpose,
       COUNT(*) AS total_trips
FROM tourism
GROUP BY travel_purpose
ORDER BY total_trips DESC;


-- Q2)Top 10 most visited destinations.
SELECT destination_country,
       COUNT(*) AS total_visits
FROM tourism
GROUP BY destination_country
ORDER BY total_visits DESC
LIMIT 10;


-- Q3)Top 10 origin countries sending most tourists.
SELECT origin_country,
       COUNT(*) AS total_trips
FROM tourism
GROUP BY origin_country
ORDER BY total_trips DESC
LIMIT 10;


-- Q4) Total trips per year (trend analysis).
SELECT year,
       COUNT(*) AS total_trips
FROM tourism
GROUP BY year
ORDER BY year ASC;


-- Q5)Most popular transport modes.
SELECT transport_mode,
       COUNT(*) AS total_used
FROM tourism
GROUP BY transport_mode
ORDER BY total_used DESC;


-- Q6)Most preferred accommodation type.
SELECT accommodation_type,
       COUNT(*) AS total_bookings
FROM tourism
GROUP BY accommodation_type
ORDER BY total_bookings DESC;


-- Q7) CHECKING WHETHER THERE ARE ANY NULL VALUES.
SELECT num_travelers, duration_nights, advance_booking_days
FROM tourism
WHERE advance_booking_days IS NULL;


-- Q8) UPDATING TOURISTS.
UPDATE tourism
SET destination_country ='Egypt'
WHERE transport_mode = 'Air';


-- Q9) DELETING SOME DATA.
DELETE FROM tourism
WHERE traveler_type = 'Couple';


-- Q10)SELECTING TOP 3 TOURISTS.
SELECT * FROM tourism
LIMIT 3;


-- Q11) RETURN THE MINIMUM DURATION NIGHTS AND ADVANCE BOOKING DAYS.
SELECT MIN(duration_nights)
FROM tourism;

SELECT MIN(advance_booking_days)
FROM tourism;


-- Q12)RETURN THE MAXIMUM budget_per_person_usd.
SELECT MAX(budget_per_person_usd)
FROM tourism;


-- Q13) RETURN THE TOTAL NO. OF ROWS.
SELECT COUNT(*)
FROM tourism;


-- Q14) RETURN WILDCARDS FROM DATASET.
SELECT * FROM tourism
WHERE origin_country LIKE 'a%';


-- Q15)RETURN STATEMENT IN FROM DATASET.
SELECT * FROM tourism
WHERE destination_country IN ('USA', 'Egypt', 'UAE');











 












