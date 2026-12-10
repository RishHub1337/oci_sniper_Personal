FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY oracle_sniper.py .

# Keep the container alive and keep retrying
CMD ["python", "-u", "oracle_sniper.py"]
