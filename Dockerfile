FROM registry.access.redhat.com/ubi9/ubi

RUN dnf install -y squid && \
    dnf clean all

RUN mkdir -p /var/log/squid /var/spool/squid && \
    chmod -R a+rwx /var/log/squid /var/spool/squid /etc/squid

EXPOSE 3128

CMD ["squid", "-N", "-d", "1"]
