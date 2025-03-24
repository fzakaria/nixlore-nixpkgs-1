From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: unbreak build by disabling a test
Date: Mon, 24 Mar 2025 22:14:25 +0000
Message-ID: <392768.c2749520101@nixpkgs.nixlore.dev>
In-Reply-To: <392768@nixpkgs.nixlore.dev>
References: <392768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392768#issuecomment-2749520101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392768`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- open-webui
- open-webui.dist

  :white_check_mark: 16 packages built:

- private-gpt
- private-gpt.dist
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
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- seagoat
- seagoat.dist

---
### `aarch64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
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
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- seagoat
- seagoat.dist

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 12 packages built:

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
- seagoat
- seagoat.dist

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 12 packages built:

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
- seagoat
- seagoat.dist
