-- TABLE ZONE
CREATE TABLE zone (
                      id           BIGSERIAL PRIMARY KEY,
                      name         VARCHAR(100) NOT NULL UNIQUE,
                      hourly_rate  DOUBLE PRECISION NOT NULL
);

-- TABLE PARKING_SPOT
CREATE TABLE parking_spot (
                              id       BIGSERIAL PRIMARY KEY,
                              code     VARCHAR(50)  NOT NULL UNIQUE,
                              type     VARCHAR(50)  NOT NULL,
                              active   BOOLEAN      NOT NULL DEFAULT TRUE,
                              zone_id  BIGINT       REFERENCES zone (id)
);

-- TABLE SENSOR
CREATE TABLE sensor (
                        id              BIGSERIAL PRIMARY KEY,
                        reference       VARCHAR(100) NOT NULL UNIQUE,
                        type            VARCHAR(50),
                        active          BOOLEAN      NOT NULL DEFAULT TRUE,
                        parking_spot_id BIGINT       REFERENCES parking_spot (id)
);

-- TABLE AVAILABILITY
CREATE TABLE availability (
                              id              BIGSERIAL PRIMARY KEY,
                              parking_spot_id BIGINT       REFERENCES parking_spot (id),
                              status          VARCHAR(20)  NOT NULL,
                              timestamp       TIMESTAMP    NOT NULL
);
