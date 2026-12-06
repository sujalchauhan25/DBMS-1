**Collision: 14 March 2024 at exactly 20:30:00.**

**Control-room report received: 20:42:00.**

A motorcyclist reaches the Redcliff control room with a damaged bike.

The other vehicle has disappeared, and there is no readable registration plate. Redcliff monitors several highways, so the control-room name does not identify the road.

The rider remembers a **northbound carriageway, lane 3**, and an impact point exactly **10 kilometres from the entry toll and 3 kilometres before the exit toll**. The vehicle continued forward. "Mile Ten" is the old local nickname for this area; all distances in the evidence and database are kilometres.

## The journey

- `highway_section` describes each monitored lane and direction, its entry and exit gates, and the distances from the surveyed candidate impact point to those gates.

- Several sections can match the rider's description. Keep every matching section until the journey evidence identifies the relevant journey.

- `toll_entry` records a journey's vehicle, section and entry time. Its `trip_id` links to exactly one `toll_exit` record. Never combine the entry from one trip with the exit from another.

- The vehicle entered **strictly before** the collision and exited **strictly after** it.

- `governed_max_speed_kmph` records the tested maximum speed of the vehicle.

- The journey evidence contains enough information to determine which vehicle could have physically been at the reported impact point and continued to the exit at the recorded times.

- Assume no intermediate exits, entrances, turn-arounds, or other ways of leaving and re-entering a section.

## The workshop trail

The workshop has an authenticated damaged job slip associated with the incident vehicle. The vehicle identifier on the slip is unreadable, but the technician confirms all of these details:

- The order was accepted on **15, 16 or 17 March 2024**, inclusive.

- It concerned a component associated with **front_left damage**.

- `impact_part_mapping` is an engineering catalogue. A part can be associated with an impact region without being an exterior body component.

- The required component was an **`outer_body`** part.

- The part was supplied for the vehicle's **own registered model**.

- the order list may contain invaild order where the parts model doesnot match the vehicals model such enteries are considered as wrong entry made by staff the worshop

- The warehouse record gives the actual arrival date. The workshop order date is **not stored separately**.

- `days_required` contains information about the standard time required for the supplied part and requested model.

- The part actually arrived on **17 through 20 March 2024**, inclusive.

- The order records identify the vehicle associated with the order. They do not store the ordering person's licence number.

The workshop records therefore provide a second trail that can be connected to the vehicle identified from the journey evidence.

## Ownership and time

The registry snapshot is dated **31 March 2024**.

Each vehicle has either no transfer or exactly one recorded transfer since registration.

For a vehicle with a transfer, the registry records the previous and current owner together with the exact transfer time.

For a vehicle without a transfer, the current owner has owned it since registration.

There are no unrecorded transfers.

All workshop orders are formally accepted in the daily **12:00:00 noon batch** on their recorded acceptance date.

For the purpose of this investigation, assume that **the person responsible for the accident would not sell the vehicle until the vehicle had been repaired**.

The ownership evidence must therefore be consistent with the same registered owner being associated with the vehicle at the relevant accident and workshop times.

## The complete chain

The evidence must be followed in order:

1. Find every monitored section matching the rider's description.

2. Find complete toll journeys that span the exact collision time.

3. Use the journey evidence to eliminate vehicles that could not have completed the reported journey.

4. From the remaining vehicles, investigate workshop orders matching the stated acceptance and arrival periods.

5. Require the supplied part to be associated with **front-left** damage and classified as **`outer_body`**.

6. Require the supplied model to match the vehicle's registered model.

7. Use the registry and workshop evidence to determine the owner associated with the vehicle at the relevant times.

8. Resolve the surviving licence number through `license` and return that person's full name.

## Your task

Identify the person who satisfies the complete journey, workshop and ownership evidence.

Return **only that person's full name**, as exactly one row and one column.

The evidence identifies a registered owner associated with the qualifying vehicle and workshop record. It does **not** establish who was driving the vehicle at the time of the collision.

All people, places and events are fictional. The cover image is decorative and contains no additional evidence.
