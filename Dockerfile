FROM ubuntu:24.04

# Create workspace
RUN mkdir /target
WORKDIR /target

# Copy project files
COPY fw.bin .
COPY rom.bin .
COPY sram.bin .
COPY regs.txt .
COPY asg2.py .
COPY requirements.txt .

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Install Python packages
RUN pip install --no-cache-dir -r requirements.txt

# Default command
CMD ["python3", "asg2.py"]
