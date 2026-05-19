with raw_hosts as (
SELECT * FROM {{ source('airbnb', 'hosts') }}
)
select
id AS host_id,
name AS host_name,
is_superhost,
created_at,
updated_at
FROM
raw_hosts