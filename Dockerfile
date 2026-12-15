ARG AIRFLOW_VERSION=3.4.1

FROM apache/airflow:3.4.0:slim

COPY --chown=airflow:0 requirements.txt /
RUN pip install --no-cache-dir "apache-airflow==${AIRFLOW_VERSION}" -r /requirements.txt

COPY --chown=airflow:0 dags/ /opt/airflow/dags/
COPY --chown=airflow:0 config/ /opt/airflow/config/
COPY --chown=airflow:0 src/ /opt/airflow/src/
COPY --chown=airflow:0 sql/ /opt/airflow/sql/