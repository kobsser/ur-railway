FROM python:3.11-slim

ENV GIT_REF=main \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg git mediainfo \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ARG GIT_REF=main
RUN set -e \
    && (git clone --depth 1 --branch "${GIT_REF}" https://github.com/TeamUltroid/Ultroid.git /app \
        || git clone https://github.com/TeamUltroid/Ultroid.git /app) \
    && cd /app \
    && git checkout "${GIT_REF}" || true

RUN pip install --upgrade pip \
    && pip install -r requirements.txt

CMD ["bash", "startup"]
