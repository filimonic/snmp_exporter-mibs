FROM alpine as mib_downloader
RUN apk add git ca-certificates make curl sed
RUN git clone https://github.com/prometheus/snmp_exporter.git /opt/snmp_exporter
WORKDIR /opt/snmp_exporter/generator
RUN make mibs

FROM scratch 
WORKDIR /mibs
COPY --from=mib_downloader /opt/snmp_exporter/generator/mibs/* .