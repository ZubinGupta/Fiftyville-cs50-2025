-- Keep a log of any SQL queries you execute as you solve the mystery.

SELECT description
FROM crime_scene_reports
WHERE month = 7 AND day = 28
AND street = 'Humphrey Street';
--  Theft of the CS50 duck took place at 10:15am at the Humphrey Street bakery.
SELECT activity, license_plate, hour, minute
FROM bakery_security_logs
WHERE month = 7 AND day = 28
AND hour = 10 AND minute > 10 AND minute < 40;

SELECT *
FROM interviews
WHERE month = 7 AND day = 28
AND transcript LIKE "%thief%";
--Car left bakery sometime from 10:15 to 10:25
--Thief withdrew money from ATM on Leggett Street before robbery
--Wanted first flight out of Fiftyville, talked for less than a minute, accomplice purchased flight ticket
SELECT *
FROM bakery_security_logs b
JOIN phone_calls c on p.phone_number = c.caller
JOIN people p ON b.license_plate = p.license_plate
JOIN passengers pa ON p.passport_number = pa.passport_number
JOIN bank_accounts ba on p.id = ba.person_id
WHERE b.month = 7 AND b.day = 28 AND c.duration <= 60 AND pa.flight_id = 36
AND hour = 10 AND minute >= 15 AND minute <= 25 AND activity = "exit"
AND c.day = 28;

SELECT *
from atm_transactions a
JOIN bank_accounts b on a.account_number = b.account_number
WHERE month = 7 AND day = 28 AND a.atm_location = "Leggett Street"  AND a.transaction_type="withdraw";

-- SELECT * from airports
-- WHERE id = (
SELECT *
FROM flights
WHERE origin_airport_id = (
    SELECT id
    FROM airports
    WHERE city = 'Fiftyville'
) AND day >= 29
ORDER BY day ASC, hour ASC, minute ASC;
-- LIMIT 1
-- );
--went to NYC 7/29 8:20, flight id 36
SELECT *
FROM bank_accounts;

select name from people
WHERE phone_number = (
SELECT c.receiver
FROM bakery_security_logs b
JOIN phone_calls c on p.phone_number = c.caller
JOIN people p ON b.license_plate = p.license_plate
JOIN passengers pa ON p.passport_number = pa.passport_number
JOIN bank_accounts ba on p.id = ba.person_id
WHERE b.month = 7 AND b.day = 28 AND c.duration <= 60 AND pa.flight_id = 36
AND hour = 10 AND minute >= 15 AND minute <= 25 AND activity = "exit"
AND c.day = 28
);
