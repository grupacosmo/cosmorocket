idf_component_register(SRCS "esp-idf-sx126x-minimal/include/sx126x.c"
                       INCLUDE_DIRS "./esp-idf-sx126x-minimal/include"
                       REQUIRES esp_driver_spi esp_driver_gpio)