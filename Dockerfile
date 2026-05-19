FROM python:3.12-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    libeigen3-dev \
    pkg-config \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender1 \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*


# Clone and setup the project
RUN git clone https://github.com/Tok/depth-surge-3d.git .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt einops

# Uninstall xFormers to prevent OOM errors and GPU compatibility issues
# xFormers is optional and causes memory issues on systems with incompatible CUDA/Python versions
RUN pip uninstall -y xformers || true

# Run the application with xFormers disabled
ENV XFORMERS_DISABLED=1
CMD ["python", "depth_surge_3d.py"]