FROM python:3.11-slim AS fetcher

ARG REF=main
WORKDIR /src

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL \
    https://github.com/GEANT/gitlab-to-forgejo/archive/refs/heads/${REF}.tar.gz \
    | tar xz --strip-components=1


FROM python:3.11-slim

WORKDIR /app

COPY --from=fetcher /src /app

# pin pyforgejo to v1.x & install requirements
RUN sed -i '/pyforgejo/d' requirements.txt \
 && pip install --no-cache-dir pyforgejo==1.0.4 \
 && pip install --no-cache-dir -r requirements.txt

ENTRYPOINT ["python3", "migrate.py"]
CMD ["--help"]
