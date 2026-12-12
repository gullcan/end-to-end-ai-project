FROM python:3.10

WORKDIR /app

ENV PYTHONUNBUFFERED=1

RUN apt-get update && \
    apt-get install -y libjpeg-dev && \
    apt-get clean

COPY requirements.txt /app/

RUN pip install --no-cache-dir -r requirements.txt

COPY . /app

EXPOSE 8041

CMD ["python", "-m", "uvicorn", "api:app", "--host", "0.0.0.0", "--port", "8041"]