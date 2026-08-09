FROM python:3.10-slim

WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend and frontend code (excluding training data)
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# Expose port (7860 is default for Hugging Face Spaces, 8000 for standard)
EXPOSE 7860

# Run uvicorn server
CMD ["uvicorn", "backend.app:app", "--host", "0.0.0.0", "--port", "7860"]
