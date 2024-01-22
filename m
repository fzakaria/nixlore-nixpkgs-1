From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs: opentelemetry-api: 1.21.0 -> 1.22.0, opentelemetry-instrumentation: 1.16.0 -> 0.43b0 (sic), opentelemetry-instrumentation-flask: init at 0.43b0
Date: Mon, 22 Jan 2024 13:56:41 +0000
Message-ID: <282349.c1904056593@nixpkgs.nixlore.dev>
In-Reply-To: <282349@nixpkgs.nixlore.dev>
References: <282349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282349#issuecomment-1904056593
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282349` at f88ea9b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- python311Packages.bentoml
- python312Packages.opentelemetry-api
- python312Packages.opentelemetry-exporter-otlp
- python312Packages.opentelemetry-exporter-otlp-proto-common
- python312Packages.opentelemetry-exporter-otlp-proto-grpc
- python312Packages.opentelemetry-exporter-otlp-proto-http
- python312Packages.opentelemetry-exporter-prometheus
- python312Packages.opentelemetry-instrumentation
- python312Packages.opentelemetry-instrumentation-asgi
- python312Packages.opentelemetry-instrumentation-flask
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-wsgi
- python312Packages.opentelemetry-sdk
- python312Packages.opentelemetry-test-utils
- python312Packages.opentelemetry-util-http

  3 packages failed to build:

- apache-airflow <https://gist.github.com/natsukium/3ee53736d99854474453d6edfc387c64>
- python311Packages.qcodes <https://gist.github.com/natsukium/042d09b2d5849b94207f9484b25a3581>
- python311Packages.qcodes-contrib-drivers

  21 packages built successfully:

- python311Packages.opentelemetry-api
- python311Packages.opentelemetry-exporter-otlp
- python311Packages.opentelemetry-exporter-otlp-proto-common
- python311Packages.opentelemetry-exporter-otlp-proto-grpc
- python311Packages.opentelemetry-exporter-otlp-proto-http
- python311Packages.opentelemetry-exporter-prometheus
- python311Packages.opentelemetry-instrumentation
- python311Packages.opentelemetry-instrumentation-aiohttp-client
- python311Packages.opentelemetry-instrumentation-asgi
- python311Packages.opentelemetry-instrumentation-django
- python311Packages.opentelemetry-instrumentation-flask
- python311Packages.opentelemetry-instrumentation-grpc
- python311Packages.opentelemetry-instrumentation-wsgi
- python311Packages.opentelemetry-proto
- python311Packages.opentelemetry-sdk
- python311Packages.opentelemetry-semantic-conventions
- python311Packages.opentelemetry-test-utils
- python311Packages.opentelemetry-util-http
- python311Packages.strawberry-graphql
- python312Packages.opentelemetry-proto
- python312Packages.opentelemetry-semantic-conventions
