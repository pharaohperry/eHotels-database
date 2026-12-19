# eHotels Database (PostgreSQL)

A relational database for a booking system that serves five hotel chains and 40 hotels. Built as a team of two for **CSI 2132: Databases I** at the University of Ottawa (Winter 2024). Demo video: [youtube.com/@mekhiperry1548](https://www.youtube.com/@mekhiperry1548)

## Schema

| Table | Holds |
| --- | --- |
| `hotel_chain` | Chains, central office, contact info |
| `hotel` | Hotels with rating (1 to 5), address, manager, chain |
| `rooms` | Room inventory, capacity, status |
| `customers` | Customer records and booking dates |
| `employees` | Staff by hotel and role |
| `archives` | Permanent history of bookings and rentals |

## What's in `hotel.sql`

- **Integrity:** primary and foreign keys with cascading updates and deletes, and `CHECK` constraints (for example, ratings between 1 and 5).
- **Triggers:** `new_room` fills in default values for new rooms, and `prevent_archive_deletion_trigger` stops anyone deleting archived records.
- **Views:** `rooms_avail` (available rooms per area) and `capacity` (room capacity per hotel).
- **Indexes:** on room status, hotel area, hotel rating, and customer and employee IDs, to speed up the most common searches.
- **Sample data:** 5 chains, 40 hotels, and rooms, customers and employees. All names and contact details are fictional.

## Run it

```bash
createdb ehotels
psql -d ehotels -f hotel.sql
```

Or open `hotel.sql` in pgAdmin and run it.

## Author

Mekhi Perry · [LinkedIn](https://linkedin.com/in/mekhi-perry-664280264) · [GitHub](https://github.com/pharaohperry)
