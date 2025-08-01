FROM python:3.10-slim

# обновляю pip, ставлю poetry,
# отключаю venv внутри контейнера - он и так изолирован:
RUN python -m pip install --upgrade pip && \
    pip install poetry && \
    poetry config virtualenvs.create false

# рабочая дир в контейнере:
WORKDIR /app

# копирую только pyproject.toml и poetry.lock:
COPY pyproject.toml poetry.lock* /app/
# сначала копирую только зависимости, чтобы кэшировать установку

# устанавливаю зависимости:
RUN poetry install --without dev  # install only [tool.poetry.dependencies]

# копи остальной код:
COPY ./app /app/app

#  в итоге получаю: app  poetry.lock  pyproject.toml

# запускаю Uvicorn:
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
