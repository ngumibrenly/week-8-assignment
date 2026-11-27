-- Week 8 Assignment: MySQL Database Backup Using mysqldump
-- Note: these are shell commands. Run them in the system terminal,
-- not inside MySQL Workbench. The -p option with no password after it
-- makes mysqldump prompt for the password.

-- =====================================================================
-- Question 1: Complete backup of the sales database
-- =====================================================================
mysqldump -u root -p sales > sales_backup.sql

-- Explanation:
--   mysqldump        MySQL's backup utility; it writes the SQL statements
--                    needed to recreate the database.
--   -u root          connects as the root user.
--   -p               prompts for the password (keeps it out of the command
--                    history).
--   sales            the database to back up (structure and data).
--   > sales_backup.sql   redirects the output into this file.
-- Why backups matter: they protect against hardware failure, accidental
-- deletion, corruption, and failed changes. A backup taken before a major
-- change lets you restore the previous state if something goes wrong.

-- =====================================================================
-- Question 2: Backup of all databases on the server
-- =====================================================================
mysqldump -u root -p --all-databases > all_databases_backup.sql

-- Explanation:
--   --all-databases  exports every database on the server, including
--                    their structure and data (and the system databases,
--                    so user accounts and privileges can be restored too).
-- Why before a migration: the new server needs every database, user, and
-- privilege to behave like the old one. A full backup also gives a safe
-- fallback if the migration fails or data is missed.

-- =====================================================================
-- Question 3: Data-only backup of the sales database
-- (Question text was not provided; written from the learning objective
--  "Generate data-only database backups". Adjust the filename if the
--  question specifies one.)
-- =====================================================================
mysqldump -u root -p --no-create-info sales > sales_data_only.sql

-- Explanation:
--   --no-create-info  leaves out the CREATE TABLE statements, so the file
--                     contains only the INSERT statements with the data.
-- Useful when the table structure already exists and only the data needs
-- to be copied or restored.
