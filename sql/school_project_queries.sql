
USE SchoolProject;

SELECT 'school_src' AS "Table Name", COUNT(*) AS "Row Count"
FROM school_src
UNION
SELECT 'school_salary_src', COUNT(*)
FROM school_salary_src;

/* Question 2 */

SELECT 
    school,
    region,
    CONCAT('$', FORMAT(REPLACE(REPLACE(starting_median, '$', ''), ',', '') + 0, 2)) AS starting_median,
    CONCAT('$', FORMAT(REPLACE(REPLACE(mid_career_median, '$', ''), ',', '') + 0, 2)) AS mid_career_median,
    CONCAT('$', FORMAT(REPLACE(REPLACE(mid_career_90, '$', ''), ',', '') + 0, 2)) AS mid_career_90
FROM school_salary_src
WHERE school = 'Rutgers University';

/* Question 3 */

SELECT 
    conference AS Conference,
    COUNT(*) AS "Number of Schools"
FROM school_src
WHERE conference IS NOT NULL
GROUP BY conference
ORDER BY COUNT(*) DESC, conference ASC;


/* Question 4 */


SELECT 
    school,
    region,
    starting_median,
    mid_career_median,
    mid_career_90
FROM school_salary_src
WHERE school LIKE '%Technology%'
   OR school LIKE '%Tech%'
   OR school LIKE '%Institute%'
   OR school LIKE '%Polytechnic%'
ORDER BY starting_median DESC;


/* Question 5 */


SELECT 
    school,
    CONCAT('$', FORMAT(REPLACE(REPLACE(starting_median, '$', ''), ',', '') + 0, 2)) AS starting_median,
    CONCAT('$', FORMAT(REPLACE(REPLACE(mid_career_median, '$', ''), ',', '') + 0, 2)) AS mid_career_median,
    CONCAT('$', FORMAT(REPLACE(REPLACE(mid_career_90, '$', ''), ',', '') + 0, 2)) AS mid_career_90
FROM school_salary_src
WHERE school IN (
    'Fairleigh Dickinson University',
    'Princeton University',
    'Rider University',
    'Rutgers University',
    'Seton Hall University',
    'Stevens Institute of Technology'
)
ORDER BY school ASC;


/* Question 6 */
SELECT DISTINCT
    s.conference,
    ss.region
FROM school_src AS s
JOIN school_salary_src AS ss
    ON s.school_name = ss.school
WHERE s.conference IS NOT NULL
ORDER BY s.conference ASC, ss.region ASC;


/* Question 7 */
SELECT 
    ss.school,
    s.conference,
    ss.region,
    ss.mid_career_median
FROM school_src AS s
JOIN school_salary_src AS ss
    ON s.school_name = ss.school
WHERE ss.region = 'Northeastern'
  AND s.conference IS NOT NULL
ORDER BY ss.mid_career_median DESC ;

/* Question 8 */

SELECT 
    ss.school,
    s.conference,
    ss.region,
    ss.starting_median,
    ss.mid_career_median,
    ss.mid_career_90
FROM school_salary_src AS ss
LEFT JOIN school_src AS s
    ON s.school_name = ss.school
WHERE ss.school = 'Dartmouth College'
  AND ss.region = 'Northeastern';




/* Question 9 */

SELECT 
    conference AS Conference,
    COUNT(*) AS Member_Count
FROM school_src
WHERE conference IS NOT NULL
GROUP BY conference
HAVING Conference IN ('Big 12','ACC', 'SEC')
ORDER BY Member_Count DESC, Conference ASC;






