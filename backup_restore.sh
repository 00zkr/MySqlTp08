#!/bin/bash

DB_NAME="universite"
TEST_DB="universite_test"
USER="root"

# Full backup with routines, triggers, events
mysqldump -u $USER -p --routines --triggers --events --single-transaction $DB_NAME > ${DB_NAME}_full.sql

# Structure only
mysqldump -u $USER -p --no-data $DB_NAME > ${DB_NAME}_schema.sql

# Data only
mysqldump -u $USER -p --no-create-info $DB_NAME > ${DB_NAME}_data.sql

# Restore into test database
mysql -u $USER -p -e "DROP DATABASE IF EXISTS $TEST_DB; CREATE DATABASE $TEST_DB;"
mysql -u $USER -p $TEST_DB < ${DB_NAME}_full.sql

# Verify
mysql -u $USER -p -e "USE $TEST_DB; SHOW TABLES; SELECT COUNT(*) FROM ETUDIANT;"

# Analyze and optimize
mysql -u $USER -p -e "USE $DB_NAME; ANALYZE TABLE INSCRIPTION; OPTIMIZE TABLE INSCRIPTION;"
