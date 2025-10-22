FROM ubuntu

LABEL maintainer="Rajdeep Sandhu <168480080+rajdeep-sandhu@users.noreply.github.com>"

USER root

COPY ./entrypoint.bash /

RUN apt -y update
RUN apt -y install curl bash
RUN chmod 755 /entrypoint.bash

USER nobody

ENTRYPOINT [ "/entrypoint.bash" ]
