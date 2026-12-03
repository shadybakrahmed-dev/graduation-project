-- queries.sql  |  graduation_project
-- Run the dump first (Dump20261204.sql), then these queries.

USE graduation_project;

-- 1) INSERT (add)
INSERT INTO Users (full_name, email, password_hash, phone, role)
VALUES ('Test User', 'test@example.com', 'hash_000', '01000000000', 'user');

-- 2) UPDATE (edit)
UPDATE Users
SET phone = '01099999999'
WHERE email = 'admin@example.com';

-- 3) SELECT (search)
SELECT * FROM Risk_Results
WHERE risk_level = 'high';

-- 4) JOIN (users with their scans)
SELECT u.full_name, s.scan_type, s.status
FROM Users u
JOIN Scan_History s ON u.user_id = s.user_id;

-- 5) DELETE (remove)
DELETE FROM Users
WHERE email = 'test@example.com';

-- 6) Relationship test: must FAIL with Error 1452 (user 999 does not exist)
INSERT INTO Scan_History (user_id, scan_type, status)
VALUES (999, 'image', 'completed');
