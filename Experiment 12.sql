-- Teacher cross-checks. PostgreSQL, not MySQL Workbench.
-- This file checks state; creation/import is explicit in Preparation.sql.
-- Connect to the prepared PostgreSQL score_lab before these queries.
SELECT current_database();
SELECT sid,sname,major FROM students ORDER BY sid;
SELECT sid,cid,score FROM scores ORDER BY cid,sid;
SELECT COUNT(*) AS practice_rows FROM scores WHERE sid=1 AND cid=102;

-- Normal score_demo run: inputs 1, 101, 84.
-- The C program inserts/updates/deletes only (1,102) in one transaction.
-- After its final COMMIT or error ROLLBACK, both checks below match the baseline.
SELECT sid,cid,score FROM scores ORDER BY cid,sid;
SELECT COUNT(*) AS practice_rows FROM scores WHERE sid=1 AND cid=102;

-- Task cross-check. Run only after reconnecting to the student's library_lab.
-- The book IDs, titles, ISBNs, prices and stock depend on the student's data.
-- SELECT book_id,title,isbn,price,stock FROM books ORDER BY book_id;

-- Make some modifications to observe the code updates.