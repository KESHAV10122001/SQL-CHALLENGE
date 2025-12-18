-- Problem 181. Employees Earning More Than Their Managers - LeetCode
-- Table: Employee

-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | id          | int     |
-- | name        | varchar |
-- | salary      | int     |
-- | managerId   | int     |
-- +-------------+---------+
-- id is the primary key (column with unique values) for this table.
-- Each row of this table indicates the ID of an employee, their name, salary, and the ID of their manager.
 

-- Write a solution to find the employees who earn more than their managers.

-- Return the result table in any order.

-- The result format is in the following example.

 

-- Example 1:

-- Input: 
-- Employee table:
-- +----+-------+--------+-----------+
-- | id | name  | salary | managerId |
-- +----+-------+--------+-----------+
-- | 1  | Joe   | 70000  | 3         |
-- | 2  | Henry | 80000  | 4         |
-- | 3  | Sam   | 60000  | Null      |
-- | 4  | Max   | 90000  | Null      |
-- +----+-------+--------+-----------+
-- Output: 
-- +----------+
-- | Employee |
-- +----------+
-- | Joe      |
-- +----------+
-- Explanation: Joe is the only employee who earns more than his manager.

SELECT e.name as Employee
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
WHERE e.salary > m.salary;

-- EXPLAINATION:
-- Foreign-Key Diagram (Most Important Visual)
-- Employee table (same table, two roles)

-- ┌──────────────┐
-- │   Employee   │
-- ├──────────────┤
-- │ Id (PK)      │◄──────────────┐
-- │ Name         │               │
-- │ Salary       │               │
-- │ ManagerId(FK)│───────────────┘
-- └──────────────┘

-- Meaning

-- Id → Primary Key (unique person)

-- ManagerId → Foreign Key pointing to another employee’s Id

-- 📌 Foreign key always points to primary key

-- So the only correct relationship is:

-- Employee.ManagerId → Manager.Id

-- 2️⃣ Real-World Analogy (Super Intuitive)

-- Think of an office ID card system.

-- Column	Real life meaning
-- Id	Employee’s own ID number
-- ManagerId	ID number written on form as “My Manager’s ID”

-- If Joe writes:

-- My Manager’s ID = 3


-- Would you match:

-- Joe.Id = Sam.ManagerId ❌


-- OR

-- Joe.ManagerId = Sam.Id ✅


-- Obviously the second.

-- 3️⃣ Why e.Id = m.ManagerId Feels Tempting (But Wrong)

-- It looks symmetric, but it isn’t.

-- What you WANT

-- Employee → Manager

-- What e.Id = m.ManagerId actually does

-- Manager → Employee

-- You reversed the direction of the relationship.

-- 4️⃣ Direction Matters (Hierarchy)
-- Correct:
-- Employee ──reports_to──▶ Manager

-- Wrong:
-- Manager ──reports_to──▶ Employee ❌


-- Hierarchy queries depend on direction.

-- 5️⃣ Mental Model That Never Fails 🧠

-- Ask yourself ONE question:

-- “Which column stores the OTHER person’s ID?”

-- Answer: ManagerId

-- So that column must be on the left side of =

-- Employee.ManagerId = Manager.Id

-- 6️⃣ Interview Trap Question (You now know the answer)

-- ❓ “Can you swap the join condition?”

-- ✅ Answer:

-- “Technically yes, but then I must also swap aliases and salary comparison. Otherwise the logic becomes inverted and incorrect.”

-- 7️⃣ One-Sentence Rule (Write this in your brain)

-- Foreign keys always join to primary keys, never the other way around.

-- 8️⃣ Bonus: How Interviewers Expect You to Think

-- They look for:
-- ✔ Correct relationship modeling
-- ✔ Clear hierarchy understanding
-- ✔ Readable alias naming
-- ✔ Logical salary comparison
-- Interview-ready one-liner 💡

-- “ManagerId is a foreign key referencing Id, so the join must be Employee.ManagerId = Manager.Id. Reversing it flips the hierarchy and breaks the salary comparison logic.”
