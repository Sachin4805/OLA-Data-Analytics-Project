USE ola;

---------------------------------------------------
-- 1. SUCCESSFUL BOOKINGS
---------------------------------------------------

SELECT *
FROM bookings
WHERE Booking_Status = 'Success';

---------------------------------------------------
-- 2. AVERAGE RIDE DISTANCE
---------------------------------------------------

SELECT Vehicle_Type,
AVG(Ride_Distance) AS avg_distance
FROM bookings
GROUP BY Vehicle_Type;

---------------------------------------------------
-- 3. TOTAL CANCELLED RIDES BY CUSTOMER
---------------------------------------------------

SELECT COUNT(*) AS total_cancelled
FROM bookings
WHERE Booking_Status = 'cancelled by Customer';

---------------------------------------------------
-- 4. TOP 5 CUSTOMERS
---------------------------------------------------

SELECT Customer_ID,
COUNT(Booking_ID) AS total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC
LIMIT 5;

---------------------------------------------------
-- 5. DRIVER CANCELLED RIDES
---------------------------------------------------

SELECT COUNT(*) AS cancelled_rides
FROM bookings
WHERE cancelled_Rides_by_Driver =
'Personal & Car related issue';

---------------------------------------------------
-- 6. MAX & MIN DRIVER RATING
---------------------------------------------------

SELECT MAX(Driver_Ratings) AS max_rating,
MIN(Driver_Ratings) AS min_rating
FROM bookings
WHERE Vehicle_Type = 'Prime Sedan';

---------------------------------------------------
-- 7. UPI PAYMENT RIDES
---------------------------------------------------

SELECT *
FROM bookings
WHERE Payment_Method = 'UPI';

---------------------------------------------------
-- 8. AVG CUSTOMER RATING
---------------------------------------------------

SELECT Vehicle_Type,
AVG(Customer_Rating) AS avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;

---------------------------------------------------
-- 9. TOTAL SUCCESSFUL BOOKING VALUE
---------------------------------------------------

SELECT SUM(Booking_Value)
AS total_successful_value
FROM bookings
WHERE Booking_Status = 'Success';

---------------------------------------------------
-- 10. INCOMPLETE RIDES
---------------------------------------------------

SELECT Booking_ID,
Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = 'Yes';

---------------------------------------------------
-- CREATE VIEWS
---------------------------------------------------

CREATE VIEW Successful_Bookings AS
SELECT *
FROM bookings
WHERE Booking_Status = 'Success';

CREATE VIEW ride_distance_for_each_vehicle AS
SELECT Vehicle_Type,
AVG(Ride_Distance) AS avg_distance
FROM bookings
GROUP BY Vehicle_Type;

CREATE VIEW cancelled_rides_by_customers AS
SELECT COUNT(*) AS total_cancelled
FROM bookings
WHERE Booking_Status = 'cancelled by Customer';

CREATE VIEW Top_5_Customers AS
SELECT Customer_ID,
COUNT(Booking_ID) AS total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC
LIMIT 5;

CREATE VIEW Rides_cancelled_by_Drivers_P_C_Issues AS
SELECT COUNT(*) AS cancelled_rides
FROM bookings
WHERE cancelled_Rides_by_Driver =
'Personal & Car related issue';

CREATE VIEW Max_Min_Driver_Rating AS
SELECT MAX(Driver_Ratings) AS max_rating,
MIN(Driver_Ratings) AS min_rating
FROM bookings
WHERE Vehicle_Type = 'Prime Sedan';

CREATE VIEW UPI_Payment AS
SELECT *
FROM bookings
WHERE Payment_Method = 'UPI';

CREATE VIEW AVG_Cust_Rating AS
SELECT Vehicle_Type,
AVG(Customer_Rating) AS avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;

CREATE VIEW total_successful_ride_value AS
SELECT SUM(Booking_Value)
AS total_successful_ride_value
FROM bookings
WHERE Booking_Status = 'Success';

CREATE VIEW Incomplete_Rides_Reason AS
SELECT Booking_ID,
Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = 'Yes';

---------------------------------------------------
-- SHOW ALL VIEWS
---------------------------------------------------

SELECT * FROM Successful_Bookings;

SELECT * FROM ride_distance_for_each_vehicle;

SELECT * FROM cancelled_rides_by_customers;

SELECT * FROM Top_5_Customers;

SELECT * FROM Rides_cancelled_by_Drivers_P_C_Issues;

SELECT * FROM Max_Min_Driver_Rating;

SELECT * FROM UPI_Payment;

SELECT * FROM AVG_Cust_Rating;

SELECT * FROM total_successful_ride_value;

SELECT * FROM Incomplete_Rides_Reason;