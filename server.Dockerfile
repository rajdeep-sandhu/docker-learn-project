FROM ubuntu

LABEL maintainer="Rajdeep Sandhu <168480080+rajdeep-sandhu@users.noreply.github.com>"

USER root

COPY ./server.bash /

RUN chmod 755 /server.bash
RUN apt -y update
RUN apt -y install bash

USER nobody

ENTRYPOINT [ "/server.bash" ]
