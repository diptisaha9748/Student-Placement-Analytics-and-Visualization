SELECT * FROM student_placement LIMIT 10;

-- Placement Count
SELECT Placement, COUNT(*) 
FROM student_placement
GROUP BY Placement;

-- Average CGPA of Placed vs Not Placed
SELECT Placement, AVG(CGPA)
FROM student_placement
GROUP BY Placement;

-- Internship Impact
SELECT Internship_Experience, COUNT(*)
FROM student_placement
WHERE Placement = 'Yes'
GROUP BY Internship_Experience;

-- Top Performing Students
SELECT College_ID, CGPA, Projects_Completed
FROM student_placement
WHERE Placement = 'Yes'
ORDER BY CGPA DESC
LIMIT 5;