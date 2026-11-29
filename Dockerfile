FROM ruby:4.0.10-alpine
RUN gem install githug:0.5.1 && apk add git
SHELL ["/bin/ash", "-eo", "pipefail", "-c"]
RUN echo y | githug
WORKDIR /git_hug
VOLUME /git_hug
