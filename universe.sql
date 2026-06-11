                                      Table "public.galaxy"
+-----------+-----------------------+-----------+----------+------------------------------------+
|  Column   |         Type          | Collation | Nullable |              Default               |
+-----------+-----------------------+-----------+----------+------------------------------------+
| galaxy_id | integer               |           | not null | nextval('galaxy_id_seq'::regclass) |
| name      | character varying(30) |           | not null |                                    |
| a         | integer               |           |          |                                    |
| b         | integer               |           |          |                                    |
| c         | numeric               |           |          |                                    |
| d         | text                  |           |          |                                    |
| e         | boolean               |           |          |                                    |
| f         | boolean               |           |          |                                    |
+-----------+-----------------------+-----------+----------+------------------------------------+
Indexes:
    "galaxy_pkey" PRIMARY KEY, btree (galaxy_id)
    "galaxy_id_key" UNIQUE CONSTRAINT, btree (galaxy_id)
Referenced by:
    TABLE "star" CONSTRAINT "star_galaxy_id_fkey" FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)

universe-> \d star
                                      Table "public.star"
+-----------+-----------------------+-----------+----------+----------------------------------+
|  Column   |         Type          | Collation | Nullable |             Default              |
+-----------+-----------------------+-----------+----------+----------------------------------+
| star_id   | integer               |           | not null | nextval('star_id_seq'::regclass) |
| name      | character varying(30) |           | not null |                                  |
| galaxy_id | integer               |           |          |                                  |
| b         | integer               |           |          |                                  |
| c         | numeric               |           |          |                                  |
| d         | text                  |           |          |                                  |
| e         | boolean               |           |          |                                  |
| f         | boolean               |           |          |                                  |
+-----------+-----------------------+-----------+----------+----------------------------------+
Indexes:
    "star_pkey" PRIMARY KEY, btree (star_id)
    "star_id_key" UNIQUE CONSTRAINT, btree (star_id)
Foreign-key constraints:
    "star_galaxy_id_fkey" FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
Referenced by:
    TABLE "planet" CONSTRAINT "planet_star_id_fkey" FOREIGN KEY (star_id) REFERENCES star(star_id)

universe-> \d planet
                                      Table "public.planet"
+-----------+-----------------------+-----------+----------+------------------------------------+
|  Column   |         Type          | Collation | Nullable |              Default               |
+-----------+-----------------------+-----------+----------+------------------------------------+
| planet_id | integer               |           | not null | nextval('planet_id_seq'::regclass) |
| name      | character varying(30) |           | not null |                                    |
| star_id   | integer               |           |          |                                    |
| b         | integer               |           |          |                                    |
| c         | numeric               |           |          |                                    |
| d         | text                  |           |          |                                    |
| e         | boolean               |           |          |                                    |
| f         | boolean               |           |          |                                    |
+-----------+-----------------------+-----------+----------+------------------------------------+
Indexes:
    "planet_pkey" PRIMARY KEY, btree (planet_id)
    "planet_id_key" UNIQUE CONSTRAINT, btree (planet_id)
Foreign-key constraints:
    "planet_star_id_fkey" FOREIGN KEY (star_id) REFERENCES star(star_id)
Referenced by:
    TABLE "moon" CONSTRAINT "moon_planet_id_fkey" FOREIGN KEY (planet_id) REFERENCES planet(planet_id)

universe-> \d moon
                                      Table "public.moon"
+-----------+-----------------------+-----------+----------+----------------------------------+
|  Column   |         Type          | Collation | Nullable |             Default              |
+-----------+-----------------------+-----------+----------+----------------------------------+
| moon_id   | integer               |           | not null | nextval('moon_id_seq'::regclass) |
| name      | character varying(30) |           | not null |                                  |
| planet_id | integer               |           |          |                                  |
| b         | integer               |           |          |                                  |
| c         | numeric               |           |          |                                  |
| d         | text                  |           |          |                                  |
| e         | boolean               |           |          |                                  |
| f         | boolean               |           |          |                                  |
+-----------+-----------------------+-----------+----------+----------------------------------+
Indexes:
    "moon_pkey" PRIMARY KEY, btree (moon_id)
    "moon_id_key" UNIQUE CONSTRAINT, btree (moon_id)
Foreign-key constraints:
    "moon_planet_id_fkey" FOREIGN KEY (planet_id) REFERENCES planet(planet_id)

universe-> \d h
                                    Table "public.h"
+--------+-----------------------+-----------+----------+-------------------------------+
| Column |         Type          | Collation | Nullable |            Default            |
+--------+-----------------------+-----------+----------+-------------------------------+
| h_id   | integer               |           | not null | nextval('h_id_seq'::regclass) |
| name   | character varying(30) |           | not null |                               |
| a      | integer               |           |          |                               |
| b      | integer               |           |          |                               |
| c      | numeric               |           |          |                               |
| d      | text                  |           |          |                               |
| e      | boolean               |           |          |                               |
| f      | boolean               |           |          |                               |
+--------+-----------------------+-----------+----------+-------------------------------+
Indexes:
    "h_pkey" PRIMARY KEY, btree (h_id)
    "h_id_key" UNIQUE CONSTRAINT, btree (h_id)













universe=> SELECT * FROM galaxy;
+-----------+---------------+-----+---+---+---+---+---+
| galaxy_id |     name      |  a  | b | c | d | e | f |
+-----------+---------------+-----+---+---+---+---+---+
|         1 | hola          |   3 |   |   |   |   |   |
|       100 | Andromeda     | 101 |   |   |   |   |   |
|       101 | Milky Way     | 102 |   |   |   |   |   |
|       102 | Triangulum    | 103 |   |   |   |   |   |
|       103 | Sombrero      | 104 |   |   |   |   |   |
|       104 | Whirlpool     | 105 |   |   |   |   |   |
|       105 | Black Eye     | 106 |   |   |   |   |   |
|       106 | Bandejas      | 107 |   |   |   |   |   |
|       107 | Centaurus A   | 108 |   |   |   |   |   |
|       108 | Cigar Galaxy  | 109 |   |   |   |   |   |
|       109 | Pinwheel      | 110 |   |   |   |   |   |
|       110 | Sunflower     | 111 |   |   |   |   |   |
|       111 | Hoag object   | 112 |   |   |   |   |   |
|       112 | Mayall object | 113 |   |   |   |   |   |
|       113 | Cosmos 3      | 114 |   |   |   |   |   |
|       114 | Orion Neb     | 115 |   |   |   |   |   |
|       115 | Tadpole       | 116 |   |   |   |   |   |
|       116 | Cartwheel     | 117 |   |   |   |   |   |
|       117 | Antennae      | 118 |   |   |   |   |   |
|       118 | Sculptor      | 119 |   |   |   |   |   |
|       119 | Sagittarius   | 120 |   |   |   |   |   |
+-----------+---------------+-----+---+---+---+---+---+
(21 rows)

universe=> SELECT * FROM star;
+---------+----------------+-----------+---+---+---+---+---+
| star_id |      name      | galaxy_id | b | c | d | e | f |
+---------+----------------+-----------+---+---+---+---+---+
|       1 | hola           |         1 |   |   |   |   |   |
|     100 | Sun            |       100 |   |   |   |   |   |
|     101 | Sirius         |       101 |   |   |   |   |   |
|     102 | Canopus        |       102 |   |   |   |   |   |
|     103 | Alpha Centauri |       103 |   |   |   |   |   |
|     104 | Arcturus       |       104 |   |   |   |   |   |
|     105 | Vega           |       105 |   |   |   |   |   |
|     106 | Capella        |       106 |   |   |   |   |   |
|     107 | Rigel          |       107 |   |   |   |   |   |
|     108 | Procyon        |       108 |   |   |   |   |   |
|     109 | Betelgeuse     |       109 |   |   |   |   |   |
|     110 | Achernar       |       110 |   |   |   |   |   |
|     111 | Hadar          |       111 |   |   |   |   |   |
|     112 | Altair         |       113 |   |   |   |   |   |
|     113 | Acrux          |       114 |   |   |   |   |   |
|     114 | Aldebaran      |       115 |   |   |   |   |   |
|     115 | Spica          |       116 |   |   |   |   |   |
|     116 | Antares        |       117 |   |   |   |   |   |
|     117 | Pollux         |       118 |   |   |   |   |   |
|     118 | Fomalhaut      |       119 |   |   |   |   |   |
|     119 | Deneb          |       119 |   |   |   |   |   |
+---------+----------------+-----------+---+---+---+---+---+
(21 rows)

universe=> SELECT * FROM planet;
+-----------+--------------------+---------+---+---+---+---+---+
| planet_id |        name        | star_id | b | c | d | e | f |
+-----------+--------------------+---------+---+---+---+---+---+
|         1 | hola               |       1 |   |   |   |   |   |
|       100 | Mercury            |     100 |   |   |   |   |   |
|       101 | Venus              |     101 |   |   |   |   |   |
|       102 | Earth              |     102 |   |   |   |   |   |
|       103 | Mars               |     103 |   |   |   |   |   |
|       104 | Jupiter            |     104 |   |   |   |   |   |
|       105 | Saturn             |     105 |   |   |   |   |   |
|       106 | Uranus             |     106 |   |   |   |   |   |
|       107 | Neptune            |     107 |   |   |   |   |   |
|       108 | Proxima Centauri b |     108 |   |   |   |   |   |
|       109 | Kepler-22b         |     109 |   |   |   |   |   |
|       110 | Gliese 581c        |     110 |   |   |   |   |   |
|       111 | TRAPPIST-1b        |     111 |   |   |   |   |   |
|       112 | TRAPPIST-1c        |     112 |   |   |   |   |   |
|       113 | TRAPPIST-1d        |     113 |   |   |   |   |   |
|       114 | HD 189733b         |     114 |   |   |   |   |   |
|       115 | 55 Cancri e        |     115 |   |   |   |   |   |
|       116 | WASP-12b           |     116 |   |   |   |   |   |
|       117 | Kepler-452b        |     117 |   |   |   |   |   |
|       118 | TOI-700 d          |     118 |   |   |   |   |   |
|       119 | Kepler-16b         |     119 |   |   |   |   |   |
+-----------+--------------------+---------+---+---+---+---+---+
(21 rows)

universe=> SELECT * FROM moon;
+---------+-----------+-----------+---+---+---+---+---+
| moon_id |   name    | planet_id | b | c | d | e | f |
+---------+-----------+-----------+---+---+---+---+---+
|       1 | hola      |         1 |   |   |   |   |   |
|     100 | Moon      |       100 |   |   |   |   |   |
|     101 | Phobos    |       101 |   |   |   |   |   |
|     102 | Deimos    |       102 |   |   |   |   |   |
|     103 | Io        |       103 |   |   |   |   |   |
|     104 | Europa    |       104 |   |   |   |   |   |
|     105 | Ganymede  |       105 |   |   |   |   |   |
|     106 | Callisto  |       106 |   |   |   |   |   |
|     107 | Titan     |       107 |   |   |   |   |   |
|     108 | Rhea      |       108 |   |   |   |   |   |
|     109 | Iapetus   |       109 |   |   |   |   |   |
|     110 | Dione     |       110 |   |   |   |   |   |
|     111 | Tethys    |       111 |   |   |   |   |   |
|     112 | Enceladus |       112 |   |   |   |   |   |
|     113 | Mimas     |       113 |   |   |   |   |   |
|     114 | Miranda   |       114 |   |   |   |   |   |
|     115 | Ariel     |       115 |   |   |   |   |   |
|     116 | Umbriel   |       116 |   |   |   |   |   |
|     117 | Titania   |       117 |   |   |   |   |   |
|     118 | Oberon    |       118 |   |   |   |   |   |
|     119 | Triton    |       119 |   |   |   |   |   |
+---------+-----------+-----------+---+---+---+---+---+
(21 rows)

universe=> SELECT * FROM h;
+------+------------+-----+---+---+---+---+---+
| h_id |    name    |  a  | b | c | d | e | f |
+------+------------+-----+---+---+---+---+---+
|  100 | Hydrogen   | 100 |   |   |   |   |   |
|  101 | Helium     | 101 |   |   |   |   |   |
|  102 | Lithium    | 102 |   |   |   |   |   |
|  103 | Beryllium  | 103 |   |   |   |   |   |
|  104 | Boron      | 104 |   |   |   |   |   |
|  105 | Carbon     | 105 |   |   |   |   |   |
|  106 | Nitrogen   | 106 |   |   |   |   |   |
|  107 | Oxygen     | 107 |   |   |   |   |   |
|  108 | Fluorine   | 108 |   |   |   |   |   |
|  109 | Neon       | 109 |   |   |   |   |   |
|  110 | Sodium     | 110 |   |   |   |   |   |
|  111 | Magnesium  | 111 |   |   |   |   |   |
|  112 | Aluminum   | 112 |   |   |   |   |   |
|  113 | Silicon    | 113 |   |   |   |   |   |
|  114 | Phosphorus | 114 |   |   |   |   |   |
|  115 | Sulfur     | 115 |   |   |   |   |   |
|  116 | Chlorine   | 116 |   |   |   |   |   |
|  117 | Argon      | 117 |   |   |   |   |   |
|  118 | Potassium  | 118 |   |   |   |   |   |
|  119 | Calcium    | 119 |   |   |   |   |   |
+------+------------+-----+---+---+---+---+---+
(20 rows)

