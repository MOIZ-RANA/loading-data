List TABLES;
SELECT * from emp_d;

CREATE OR REPLACE FILE FORMAT parquet_fixed
  TYPE = 'PARQUET'
  COMPRESSION = 'SNAPPY';

CREATE TABLE our_paraquettable(
    datacolumn VARIANT
);

CREATE OR REPLACE STAGE parquet_stag
FILE_FORMAT=parquet_fixed;


COPY INTO our_paraquettable
FROM @parquet_stag
FILE_FORMAT=(FORMAT_NAME=parquet_fixed)
ON_ERROR=CONTINUE;

SELECT * FROM our_paraquettable;

-- copying data from a table to a stage 
CREATE STAGE unloading_stage
FILE_FORMAT=parquet_fixed;

COPY INTO @unloading_stage
FROM our_paraquettable
FILE_FORMAT=(FORMAT_NAME=parquet_fixed);

COPY FILES INTO @STAGE_DATA 
FROM @STAGE_CSV;

ALTER TABLE our_paraquettable
SET DATA_RETENTION_TIME_IN_DAYS=3;

desc TABLE our_paraquettable;

SHOW @unloading_stage;

SHOW TABLES;

ALTER DATABASE REVISION_DB
SET DATA_RETENTION_TIME_IN_DAYS=5;

SHOW DATABASES;

SHOW SCHEMAS;

ALTER USER MUHAMMADMOIZ ALTER SET MINS_TO_BYPASS_NETWORK_POLICY = 0;

