FROM python:3.12-slim

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        iproute2 \
        iputils-ping \
        nmap \
        traceroute \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY web_dashboard.py .


EXPOSE 8501

CMD ["streamlit", "run", "web_dashboard.py", "--server.address=0.0.0.0"]

