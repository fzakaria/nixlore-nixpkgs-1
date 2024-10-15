From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.opentelemetry-proto: fix `protobuf` version
Date: Tue, 15 Oct 2024 10:08:17 +0000
Message-ID: <348738.c2413464478@nixpkgs.nixlore.dev>
In-Reply-To: <348738@nixpkgs.nixlore.dev>
References: <348738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348738#issuecomment-2413464478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348738`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.opentelemetry-exporter-otlp
- python311Packages.opentelemetry-exporter-otlp-proto-grpc
- python311Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python311Packages.opentelemetry-exporter-otlp-proto-http
- python311Packages.opentelemetry-exporter-otlp-proto-http.dist
- python311Packages.opentelemetry-exporter-otlp.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.opentelemetry-exporter-otlp
- python312Packages.opentelemetry-exporter-otlp-proto-grpc
- python312Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python312Packages.opentelemetry-exporter-otlp-proto-http
- python312Packages.opentelemetry-exporter-otlp-proto-http.dist
- python312Packages.opentelemetry-exporter-otlp.dist

  :white_check_mark: 8 packages built:

- python311Packages.opentelemetry-exporter-otlp-proto-common
- python311Packages.opentelemetry-exporter-otlp-proto-common.dist
- python311Packages.opentelemetry-proto
- python311Packages.opentelemetry-proto.dist
- python312Packages.opentelemetry-exporter-otlp-proto-common
- python312Packages.opentelemetry-exporter-otlp-proto-common.dist
- python312Packages.opentelemetry-proto
- python312Packages.opentelemetry-proto.dist

---
### `aarch64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist

  :x: 12 packages failed to build:

- python311Packages.opentelemetry-exporter-otlp
- python311Packages.opentelemetry-exporter-otlp-proto-grpc
- python311Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python311Packages.opentelemetry-exporter-otlp-proto-http
- python311Packages.opentelemetry-exporter-otlp-proto-http.dist
- python311Packages.opentelemetry-exporter-otlp.dist
- python312Packages.opentelemetry-exporter-otlp
- python312Packages.opentelemetry-exporter-otlp-proto-grpc
- python312Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python312Packages.opentelemetry-exporter-otlp-proto-http
- python312Packages.opentelemetry-exporter-otlp-proto-http.dist
- python312Packages.opentelemetry-exporter-otlp.dist

  :white_check_mark: 8 packages built:

- python311Packages.opentelemetry-exporter-otlp-proto-common
- python311Packages.opentelemetry-exporter-otlp-proto-common.dist
- python311Packages.opentelemetry-proto
- python311Packages.opentelemetry-proto.dist
- python312Packages.opentelemetry-exporter-otlp-proto-common
- python312Packages.opentelemetry-exporter-otlp-proto-common.dist
- python312Packages.opentelemetry-proto
- python312Packages.opentelemetry-proto.dist

---
### `x86_64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  :x: 20 packages failed to build:

- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.opentelemetry-exporter-otlp
- python311Packages.opentelemetry-exporter-otlp-proto-grpc
- python311Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python311Packages.opentelemetry-exporter-otlp-proto-http
- python311Packages.opentelemetry-exporter-otlp-proto-http.dist
- python311Packages.opentelemetry-exporter-otlp.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.opentelemetry-exporter-otlp
- python312Packages.opentelemetry-exporter-otlp-proto-grpc
- python312Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python312Packages.opentelemetry-exporter-otlp-proto-http
- python312Packages.opentelemetry-exporter-otlp-proto-http.dist
- python312Packages.opentelemetry-exporter-otlp.dist

  :white_check_mark: 8 packages built:

- python311Packages.opentelemetry-exporter-otlp-proto-common
- python311Packages.opentelemetry-exporter-otlp-proto-common.dist
- python311Packages.opentelemetry-proto
- python311Packages.opentelemetry-proto.dist
- python312Packages.opentelemetry-exporter-otlp-proto-common
- python312Packages.opentelemetry-exporter-otlp-proto-common.dist
- python312Packages.opentelemetry-proto
- python312Packages.opentelemetry-proto.dist

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  :x: 22 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.opentelemetry-exporter-otlp
- python311Packages.opentelemetry-exporter-otlp-proto-grpc
- python311Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python311Packages.opentelemetry-exporter-otlp-proto-http
- python311Packages.opentelemetry-exporter-otlp-proto-http.dist
- python311Packages.opentelemetry-exporter-otlp.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.opentelemetry-exporter-otlp
- python312Packages.opentelemetry-exporter-otlp-proto-grpc
- python312Packages.opentelemetry-exporter-otlp-proto-grpc.dist
- python312Packages.opentelemetry-exporter-otlp-proto-http
- python312Packages.opentelemetry-exporter-otlp-proto-http.dist
- python312Packages.opentelemetry-exporter-otlp.dist

  :white_check_mark: 8 packages built:

- python311Packages.opentelemetry-exporter-otlp-proto-common
- python311Packages.opentelemetry-exporter-otlp-proto-common.dist
- python311Packages.opentelemetry-proto
- python311Packages.opentelemetry-proto.dist
- python312Packages.opentelemetry-exporter-otlp-proto-common
- python312Packages.opentelemetry-exporter-otlp-proto-common.dist
- python312Packages.opentelemetry-proto
- python312Packages.opentelemetry-proto.dist
