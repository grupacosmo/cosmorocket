#!/bin/bash
echo "The script must be run in ESP-IDF Terminal - in VS Code it can be launched in"
echo "View -> Command Palette -> ESP-IDF: Open ESP-IDF Terminal (or Ctrl + E T)"

parttool.py -b 1000000 read_partition --partition-name=littlefs --output "data-partition.bin"

pip install littlefs-tools
rm -rf data-partition
littlefs extract -d data-partition --image data-partition.bin

python3 decode_binary_data.py data-partition
echo "Decoded data can be found in .TXT files inside data-partition/ subdirectory"
