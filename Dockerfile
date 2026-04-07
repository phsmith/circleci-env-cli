FROM python:3.13-alpine

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

COPY circleci_env_cli.py ./
RUN uv sync --frozen --no-dev

ENTRYPOINT ["uv", "run", "--no-sync", "circleci-env-cli"]
