FROM ruby:3.4.10-slim-trixie AS builder

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build

COPY Gemfile Gemfile.lock ./

ENV BUNDLE_DEPLOYMENT=true \
    BUNDLE_PATH=/opt/bundle

RUN bundle install

FROM ruby:3.4.10-slim-trixie

RUN groupadd --gid 1000 vscode \
    && useradd --create-home --uid 1000 --gid vscode vscode

WORKDIR /usr/src/app

COPY --from=builder /opt/bundle /opt/bundle

COPY --chown=vscode:vscode . .

USER vscode

ENV BUNDLE_DEPLOYMENT=true \
    BUNDLE_PATH=/opt/bundle

EXPOSE 4000

CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--watch"]
