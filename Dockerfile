FROM pretix/standalone:2026.10.2

USER root

RUN apt-get update && apt-get install -y --no-install-recommends --only-upgrade linux-libc-dev && rm -rf /var/lib/apt/lists/*

RUN pip3 install pretix-passbook==1.14.2 pretix-fontpack-free==1.11.2

USER pretixuser


RUN cd /pretix/src && make production

USER root

# npm and node_modules are build-time only; Vite and npm's bundled cross-spawn stay out of the runtime image
RUN rm -rf /pretix/node_modules /pretix/src/node_modules /usr/lib/node_modules/npm /usr/lib/node_modules/corepack /usr/local/lib/node_modules/npm /usr/bin/npm /usr/bin/npx /usr/bin/corepack /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack

RUN sed -i '/location \/media\/ {/a\	    add_header Access-Control-Allow-Origin "*";' /etc/nginx/nginx.conf

USER pretixuser
