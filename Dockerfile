FROM python:3.15.2-alpine@sha256:730e98cd3e2b865e159a374ae3297bb811cee716e94bb027865e53ea805b4614 AS test

WORKDIR /app

COPY . /app/vault-init

RUN pip3 install -r vault-init/requirements.txt -r vault-init/requirements-dev.txt

RUN pytest vault-init/tests/

FROM python:3.15.2-alpine@sha256:730e98cd3e2b865e159a374ae3297bb811cee716e94bb027865e53ea805b4614

WORKDIR /app

COPY . /app/vault-init

RUN pip3 install -r vault-init/requirements.txt

CMD ["python", "-u", "/app/vault-init/main.py"]
