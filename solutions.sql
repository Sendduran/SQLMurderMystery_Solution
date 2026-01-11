/* ============================================================
   SQL MURDER MYSTERY – STEP-BY-STEP INVESTIGATION
   Author: <Your Name>
   Purpose: Demonstrate SQL querying, joins, filtering,
            and logical deduction for interview review
   Database: SQLite (Knight Lab – SQL Murder Mystery)
   ============================================================ */


/* ------------------------------------------------------------
   STEP 1: Retrieve the crime scene report
   ------------------------------------------------------------
   - Date: January 15, 2018
   - City: SQL City
   - Crime Type: Murder
   ------------------------------------------------------------ */

SELECT *
FROM crime_scene_report
WHERE date = 20180115
  AND city = 'SQL City'
  AND type = 'murder';

/*
Crime Scene Description:
- Two witnesses
- Witness 1: Lives at the last house on "Northwestern Dr"
- Witness 2: Named Annabel, lives on "Franklin Ave"
*/


/* ------------------------------------------------------------
   STEP 2: Identify Witness #1
   ------------------------------------------------------------
   - Last house on Northwestern Dr
   - Highest address number
   ------------------------------------------------------------ */

SELECT *
FROM person
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC
LIMIT 1;

/*
Witness 1 Identified:
- Name: Morty Schapiro
- Person ID: 14887
*/


/* ------------------------------------------------------------
   STEP 3: Identify Witness #2
   ------------------------------------------------------------
   - Name contains "Annabel"
   - Lives on Franklin Ave
   ------------------------------------------------------------ */

SELECT *
FROM person
WHERE address_street_name = 'Franklin Ave'
  AND name LIKE '%Annabel%';

/*
Witness 2 Identified:
- Name: Annabel Miller
- Person ID: 16371
*/


/* ------------------------------------------------------------
   STEP 4: Retrieve Interview of Witness #2 (Annabel Miller)
   ------------------------------------------------------------ */

SELECT i.*
FROM interview i
JOIN person p
  ON p.id = i.person_id
WHERE p.name = 'Annabel Miller';

/*
Interview Insight:
- Annabel recognized the killer from her gym
- She worked out on January 9, 2018
*/


/* ------------------------------------------------------------
   STEP 5: Find people who checked into the gym on Jan 9, 2018
   ------------------------------------------------------------ */

SELECT p.id, p.name
FROM person p
JOIN get_fit_now_member m
  ON p.id = m.person_id
JOIN get_fit_now_check_in mc
  ON m.id = mc.membership_id
WHERE mc.check_in_date = 20180109;


/* ------------------------------------------------------------
   STEP 6: Retrieve Interview of Witness #1 (Morty Schapiro)
   ------------------------------------------------------------ */

SELECT *
FROM interview
WHERE person_id = 14887;

/*
Interview Insight:
- Killer carried a "Get Fit Now Gym" bag
- Membership ID starts with "48Z"
- Only GOLD members have these bags
- Car plate includes "H42W"
*/


/* ------------------------------------------------------------
   STEP 7: Filter suspects based on Witness #1 clues
   ------------------------------------------------------------ */

SELECT *
FROM person p
JOIN get_fit_now_member m
  ON p.id = m.person_id
JOIN drivers_license dl
  ON p.license_id = dl.id
WHERE m.id LIKE '48Z%'
  AND m.membership_status = 'gold'
  AND dl.plate_number LIKE '%H42W%';


/* ------------------------------------------------------------
   STEP 8: Combine BOTH witness clues
   ------------------------------------------------------------
   - Gold gym member with ID starting "48Z"
   - Plate contains "H42W"
   - Checked into gym on Jan 9, 2018
   ------------------------------------------------------------ */

SELECT p.*
FROM person p
JOIN get_fit_now_member m
  ON p.id = m.person_id
JOIN drivers_license dl
  ON p.license_id = dl.id
JOIN get_fit_now_check_in mc
  ON m.id = mc.membership_id
WHERE m.id LIKE '48Z%'
  AND m.membership_status = 'gold'
  AND dl.plate_number LIKE '%H42W%'
  AND mc.check_in_date = 20180109;

/*
Murderer Identified:
- Name: Jeremy Bowers
- Person ID: 67318
*/


/* ------------------------------------------------------------
   STEP 9: Submit the murderer
   ------------------------------------------------------------ */

INSERT INTO solution VALUES (1, 'Jeremy Bowers');

SELECT value FROM solution;


/* ============================================================
   PART 2: FINDING THE REAL VILLAIN (MASTER MIND)
   ============================================================ */


/* ------------------------------------------------------------
   STEP 10: Retrieve interview of the murderer
   ------------------------------------------------------------ */

SELECT i.*
FROM interview i
JOIN person p
  ON i.person_id = p.id
WHERE p.name = 'Jeremy Bowers';

/*
Interview Insight:
- Hired by a wealthy woman
- Height: 65–67 inches
- Hair color: Red
- Car: Tesla Model S
- Attended SQL Symphony Concert 3 times in Dec 2017
*/


/* ------------------------------------------------------------
   STEP 11: Identify suspect matching all constraints
   ------------------------------------------------------------ */

SELECT p.*
FROM person p
JOIN facebook_event_checkin fbe
  ON p.id = fbe.person_id
WHERE fbe.event_name LIKE '%SQL Symphony%'
  AND fbe.date LIKE '201712__'
GROUP BY p.id
HAVING COUNT(*) = 3

INTERSECT

SELECT p.*
FROM person p
JOIN drivers_license dl
  ON p.license_id = dl.id
WHERE dl.height BETWEEN 65 AND 67
  AND dl.hair_color = 'red'
  AND dl.car_make = 'Tesla'
  AND dl.car_model = 'Model S';

/*
Mastermind Identified:
- Name: Miranda Priestly
- Person ID: 99716
*/


/* ------------------------------------------------------------
   STEP 12: Submit the real villain
   ------------------------------------------------------------ */

INSERT INTO solution VALUES (1, 'Miranda Priestly');

SELECT value FROM solution;

/*
Final Result:
✔ Murderer found
✔ Mastermind identified
✔ Case closed
*/
