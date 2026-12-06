--finding section 
SELECT section_id, highway_code, entry_toll, exit_toll,
       entry_distance_km, exit_distance_km
FROM highway_section
WHERE lane_no = 3
  AND direction = 'northbound'
  AND entry_distance_km = 10
  AND exit_distance_km = 3
ORDER BY section_id;


SELECT e.trip_id, e.vehicle_no, e.section_id,
       e.entry_time, x.exit_time
FROM toll_entry e
JOIN toll_exit x ON x.trip_id = e.trip_id
WHERE e.section_id IN (
    'S-216426', 'S-594066', 'S-907440', 'S-965920'
)
  AND e.entry_time < TIMESTAMP '2024-03-14 20:30:00'
  AND x.exit_time > TIMESTAMP '2024-03-14 20:30:00'
ORDER BY e.trip_id;



SELECT e.trip_id, e.vehicle_no, e.section_id,
       v.model_id, v.governed_max_speed_kmph,
       EXTRACT(EPOCH FROM
           (TIMESTAMP '2024-03-14 20:30:00' - e.entry_time))/3600
           AS hours_before_impact,
       EXTRACT(EPOCH FROM
           (x.exit_time - TIMESTAMP '2024-03-14 20:30:00'))/3600
           AS hours_after_impact
FROM toll_entry e
JOIN toll_exit x ON x.trip_id = e.trip_id
JOIN highway_section s ON s.section_id = e.section_id
JOIN vehicle v ON v.vehicle_no = e.vehicle_no
WHERE e.vehicle_no IN (
    'V-429635', 'V-803899', 'V-197682', 'V-495491', 'V-555264',
    'V-300562', 'V-623333', 'V-378486', 'V-536613', 'V-912440',
    'V-653189', 'V-504811', 'V-773543', 'V-691438', 'V-413223'
)
  AND (TIMESTAMP '2024-03-14 20:30:00' - e.entry_time)
        * v.governed_max_speed_kmph
        >= INTERVAL '1 hour' * s.entry_distance_km
  AND (x.exit_time - TIMESTAMP '2024-03-14 20:30:00')
        * v.governed_max_speed_kmph
        >= INTERVAL '1 hour' * s.exit_distance_km
ORDER BY e.vehicle_no, e.trip_id;



SELECT o.order_id, o.vehicle_no,
       a.part_id, a.model_id,
       a.arrival_date - d.required_days AS inferred_order_date,
       a.arrival_date
FROM orders o
JOIN order_part_arrival a ON a.order_id = o.order_id
JOIN days_required d
  ON d.part_id = a.part_id
 AND d.model_id = a.model_id
JOIN part p ON p.part_id = a.part_id
WHERE o.vehicle_no IN (
    'V-197682', 'V-300562', 'V-378486', 'V-413223', 'V-429635',
    'V-495491', 'V-504811', 'V-555264', 'V-623333', 'V-653189',
    'V-691438', 'V-803899', 'V-912440'
)
  AND a.arrival_date - d.required_days
        BETWEEN DATE '2024-03-15' AND DATE '2024-03-17'
  AND a.arrival_date
        BETWEEN DATE '2024-03-17' AND DATE '2024-03-20'
  AND EXISTS (
      SELECT 1
      FROM impact_part_mapping m
      WHERE m.region_name = 'front_left'
        AND m.part_id = a.part_id
  )
  AND p.part_category = 'outer_body'
ORDER BY o.order_id;

SELECT o.order_id, o.vehicle_no,
       v.model_id AS vehicle_model,
       a.part_id, a.model_id AS supplied_model,
       a.arrival_date - d.required_days AS inferred_order_date,
       a.arrival_date
FROM orders o
JOIN vehicle v ON v.vehicle_no = o.vehicle_no
JOIN order_part_arrival a ON a.order_id = o.order_id
JOIN days_required d
  ON d.part_id = a.part_id
 AND d.model_id = a.model_id
JOIN part p ON p.part_id = a.part_id
WHERE o.order_id IN (
    'O-159800', 'O-299255', 'O-322837', 'O-401940', 'O-660531',
    'O-755600', 'O-NEAR008', 'O-NEAR012', 'O-NEAR013'
)
  AND a.model_id = v.model_id
  AND a.arrival_date - d.required_days
        BETWEEN DATE '2024-03-15' AND DATE '2024-03-17'
  AND a.arrival_date
        BETWEEN DATE '2024-03-17' AND DATE '2024-03-20'
  AND EXISTS (
      SELECT 1
      FROM impact_part_mapping m
      WHERE m.region_name = 'front_left'
        AND m.part_id = a.part_id
  )
  AND p.part_category = 'outer_body'
ORDER BY o.order_id;

SELECT o.order_id,
       o.vehicle_no,
       a.arrival_date - d.required_days AS inferred_order_date,
       CASE
           WHEN v.sold_at IS NULL THEN v.current_owner_license
           WHEN (a.arrival_date - d.required_days + TIME '12:00:00') < v.sold_at
               THEN v.previous_owner_license
           ELSE v.current_owner_license
       END AS owner_at_order,
       CASE
           WHEN v.sold_at IS NULL THEN v.current_owner_license
           WHEN TIMESTAMP '2024-03-14 20:30:00' < v.sold_at
               THEN v.previous_owner_license
           ELSE v.current_owner_license
       END AS owner_at_incident
FROM orders o
JOIN vehicle v ON v.vehicle_no = o.vehicle_no
JOIN order_part_arrival a ON a.order_id = o.order_id
JOIN days_required d
  ON d.part_id = a.part_id
 AND d.model_id = a.model_id
WHERE o.order_id IN (
    'O-159800', 'O-322837', 'O-401940', 'O-660531', 'O-NEAR008',
    'O-NEAR012', 'O-NEAR013'
)
  AND
      CASE
          WHEN v.sold_at IS NULL THEN v.current_owner_license
          WHEN (a.arrival_date - d.required_days + TIME '12:00:00') < v.sold_at
              THEN v.previous_owner_license
          ELSE v.current_owner_license
      END
      =
      CASE
          WHEN v.sold_at IS NULL THEN v.current_owner_license
          WHEN TIMESTAMP '2024-03-14 20:30:00' < v.sold_at
              THEN v.previous_owner_license
          ELSE v.current_owner_license
      END
ORDER BY o.order_id;


SELECT name AS answer
FROM license
WHERE license_no = 'L-512904';

