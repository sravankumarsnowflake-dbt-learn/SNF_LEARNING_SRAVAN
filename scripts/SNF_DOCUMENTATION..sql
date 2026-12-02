SNOWFLAKE OVERVIEW:
===================

Snowflake is a cloud based DWH available as SAAS(software as service).snowflake enables data storarege and analytical solutions.
snowflake does'nt have their own infrastructure, so currently it can be setup on AZURE,AWS,GCP.
Snowflake is pure SQl database,It orgonises the data into multiple micro partitions that are internally optimised and compressed.
and it uses columnar format to store data.


Architecture:
Snowflake is made up with 3 layers.
1.CLOUD SERVICES: This layer is a collection of services and it coordinates activities across snowflake.
  -Manages authentications,access control,security.
  -Handles the metadata.
2.QUERY PROCESSING: This is the actual processing unit of snowflake. it process queries using virtula warehouses.

3.DATABASE STORAGE: In this layer data will be stored in columnar format in micro partiotions

STAGES: Stages are locations where the data file are stored. which helps to load and unloading data into target tables.

Snowflake will supports 2 types of stages.
1.Internal Stage: Internal staegs will store fils internally in snowflake.

EXAMPLE QUERY:
  CREATE OR REPLACE STAGE <STAGE_NAME>;

2.EXTERNAL STAGE: This stages are similar as internal stage except the files stored in externallocation like AWS,GCP,AZURE BOB STORAGE.
Thsi stage having 3 types.
  * user stage: each user in snowflake is automatically assigned to user stage to store files. these stages are refferenced using "@~".
  user stages are useful is your files will only be accessed by a single user.

  *Table stage: Each table in snowflake has an associated with table stage. thi is refferenced with  " @% ".
  this stages are usefull if your files need to be accesed to multiple users but only need to be copied into single table.

  *Name stage: these stages are created manually.these stages can be share to multiple users and tables.

  
