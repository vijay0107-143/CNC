# CNC Door Catalog — Premium + Image Fixed Edition

This version fixes broken design images and adds a writable `uploads/` folder.

### If your database is already imported
In phpMyAdmin select `cnc_door_catalog` -> SQL and run the contents of:
`database/fix_images.sql`

Or import `database/fix_images.sql`.

### If installing from scratch
Import:
`database/cnc_door_catalog.sql`

### Run
Place the folder in:
`C:/xampp/htdocs/CNC-Door-Catalog`

Open:
`http://localhost/CNC-Door-Catalog/`

Admin:
`http://localhost/CNC-Door-Catalog/admin/login.php`

Username: admin
Password: admin123

Uploaded images are stored in `uploads/`.
