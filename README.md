# Pico Firmware Security Analysis: Protocol Reverse Engineering & Unicorn Rehosting

This project presents a firmware-security evaluation of a Raspberry Pi Pico hardware token, performed as part of a university coursework.
The work includes:
- UART and SPI protocol reverse engineering
- Hardware probing with a Logic Analyzer
- Extraction of embedded flags
- Firmware rehosting using the Unicorn ARM emulator
- Automated PIN iteration and verification
- Docker-based reproducible execution environment

## Requirements
To run the rehosting script outside Docker, install the dependencies from `requirements.txt`:
```bash
pip install -r requirements.txt
```

## Repository Structure
```
.
├── pico_firmware_security_analysis.pdf   # Technical report
├── sshs.elf                              # Firmware
├── sshs.uf2                              # Flashable firmware image
├── fw.bin                                # Flash memory dump
├── rom.bin                               # ROM dump
├── sram.bin                              # RAM dump
├── regs.txt                              # Register snapshot
├── asg2.py                               # Rehosting script (Unicorn)
├── requirements.txt
├── Dockerfile
└── run.sh
```


## Running the Firmware Rehosting
```bash
chmod +x run.sh
./run.sh
```

