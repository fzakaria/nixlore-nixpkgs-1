From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.20 -> 0.6.3
Date: Sat, 31 May 2025 17:22:03 +0000
Message-ID: <410882.c2925470093@nixpkgs.nixlore.dev>
In-Reply-To: <410882@nixpkgs.nixlore.dev>
References: <410882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410882#issuecomment-2925470093
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410882`
Commit: `bfe3c2de6ff8c44a5381ad28c2d0ca71c85b4078`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 18 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist

---
### `x86_64-darwin`

  :white_check_mark: 18 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist

---
### `aarch64-darwin`

  :white_check_mark: 18 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist

---

Error logs: `x86_64-linux`

open-webui
<pre>      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3
  starlette 0.46.1 (/nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1
Found duplicated packages in closure for dependency 'opentelemetry_instrumentation_fastapi':
  opentelemetry_instrumentation_fastapi 0.52b1 (/nix/store/dnwri37psbrm1p1kh780s6ksdslv1g4d-python3.12-opentelemetry-instrumentation-fastapi-0.52b1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/dnwri37psbrm1p1kh780s6ksdslv1g4d-python3.12-opentelemetry-instrumentation-fastapi-0.52b1
  opentelemetry_instrumentation_fastapi 0.52b1 (/nix/store/k3nj9npk6ifrdqmf9xdyidmqkjz9ylk1-python3.12-opentelemetry-instrumentation-fastapi-0.52b1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/k3nj9npk6ifrdqmf9xdyidmqkjz9ylk1-python3.12-opentelemetry-instrumentation-fastapi-0.52b1

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

private-gpt
<pre>    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
Found duplicated packages in closure for dependency 'starlette':
  starlette 0.46.1 (/nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1
  starlette 0.45.3 (/nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python312Packages.private-gpt
<pre>    dependency chain:
      this derivation: /nix/store/6594x04y0n5r0qv288y6c7g8yvm5vxbq-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
Found duplicated packages in closure for dependency 'starlette':
  starlette 0.46.1 (/nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1)
    dependency chain:
      this derivation: /nix/store/6594x04y0n5r0qv288y6c7g8yvm5vxbq-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1
  starlette 0.45.3 (/nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3)
    dependency chain:
      this derivation: /nix/store/6594x04y0n5r0qv288y6c7g8yvm5vxbq-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>
