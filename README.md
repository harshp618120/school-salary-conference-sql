# School Salary and Conference Analysis (SQL)

Small SQL project from the Business Data Management course at Rutgers Business School. It combines a college salary dataset with athletic conference membership to practice data cleaning, joins, filtering, and aggregation in MySQL.

**Tools:** MySQL, MySQL Workbench, SQL

## Data
| File | Rows | Description |
|---|---|---|
| `data/school_salary_src.csv` | 327 | School, region, and starting, mid-career, and 90th-percentile mid-career salaries |
| `data/school_src.csv` | 78 | School name and athletic conference |

Salary columns are stored as text with `$` and `,` characters, so the queries clean them with `REPLACE` and cast them to numbers before formatting.

## What the queries do
- Count rows in each source table (`UNION`)
- Clean and format salary values for a single school
- Count schools per conference (`GROUP BY`, `ORDER BY`)
- Find technology-focused schools with keyword filters (`LIKE`)
- Compare selected New Jersey schools side by side (`IN`)
- Map each conference to the regions its member schools are in (`JOIN`, `DISTINCT`)
- Rank Northeastern schools in a conference by mid-career median salary
- Use a `LEFT JOIN` to keep schools with no conference match (Dartmouth)
- Filter grouped results with `HAVING` (Big 12, ACC, SEC)

## Repository layout
- `sql/school_project_queries.sql`: all queries
- `data/`: source CSVs
- `results/`: screenshots of query output

## How to run
1. In MySQL Workbench, create a database named `SchoolProject`.
2. Import `school_src.csv` and `school_salary_src.csv` into tables named `school_src` and `school_salary_src` using the Table Data Import Wizard.
3. Run `sql/school_project_queries.sql`.

## Results
Each screenshot below is the output of the matching query in `sql/school_project_queries.sql`.

**Question 1: Row counts.** Confirms the imports worked: `school_src` has 78 schools and `school_salary_src` has 327 schools.

![Q1](results/q1_row_counts.png)

**Question 2: Rutgers salary.** Shows Rutgers University (Northeastern region) with a starting median salary of $50,300, a mid-career median of $91,800, and a 90th-percentile mid-career salary of $176,000. The raw text values were cleaned and reformatted as dollar amounts.

![Q2](results/q2_rutgers_salary.png)

**Question 3: Schools per conference.** Big Ten has the most schools (17), followed by ACC, Big 12, and SEC (16 each), Patriot (10), Pac-12 (2), and Independent (1).

![Q3](results/q3_schools_per_conference.png)

**Question 4: Technology-focused schools.** Lists schools with "Technology", "Tech", "Institute", or "Polytechnic" in the name, sorted by starting salary. Caltech ($75,500) and MIT ($72,200) are highest. Some schools have blank mid-career values because the source data is missing them.

![Q4](results/q4_technology_schools.png)

**Question 5: New Jersey schools compared.** Side-by-side salaries for six New Jersey schools. Princeton is highest ($66,500 starting, $131,000 mid-career), followed by Stevens, then Rutgers, Seton Hall, Fairleigh Dickinson, and Rider.

![Q5](results/q5_nj_schools_comparison.png)

**Question 6: Conferences and regions.** A join of both tables showing which salary regions each conference's schools fall in. Big Ten spans five regions, while Pac-12 appears in only one (Western).

![Q6](results/q6_conference_regions.png)

**Question 7: Northeastern schools by mid-career salary.** Ranks the 10 Northeastern schools that belong to a conference. Army ($120,000) is highest, followed by Bucknell, Colgate, and Lafayette, and Pittsburgh ($74,000) is lowest.

![Q7](results/q7_northeastern_by_mid_career.png)

**Question 8: Dartmouth (LEFT JOIN).** Dartmouth appears in the salary data ($58,000 starting, $134,000 mid-career) but has no conference, so the conference column shows `NULL`. This shows how a `LEFT JOIN` keeps schools that have no match.

![Q8](results/q8_dartmouth_left_join.png)

**Question 9: Big 12, ACC, and SEC.** Filters grouped results with `HAVING`. All three conferences have 16 member schools.

![Q9](results/q9_big12_acc_sec.png)

## Notes
- The two tables are joined on school name. A few names are written differently in each file (for example `Rutgers` vs. `Rutgers University`), so those schools do not appear in the joined results.
