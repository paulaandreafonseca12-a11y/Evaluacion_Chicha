FROM python:3.14-slim
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /Evaluacion_Chicha

RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq-dev \
    gcc \   
    && rm -rf /var/lib/apt/lists/*

    COPY requirements.txt /Evaluacion_Chicha/
    RUN pip install --no-cache-dir -r requirements.txt

    COPY . /Evaluacion_Chicha/

    EXPOSE 8000

    CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]