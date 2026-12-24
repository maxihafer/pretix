FROM pretix/standalone:2026.10.2

USER root

RUN pip3 install pretix-passbook==1.14.2 pretix-fontpack-free==1.11.2

USER pretixuser


RUN cd /pretix/src && make production

USER root

RUN sed -i '/location \/media\/ {/a\	    add_header Access-Control-Allow-Origin "*";' /etc/nginx/nginx.conf

USER pretixuser
