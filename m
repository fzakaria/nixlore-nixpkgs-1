From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitnet
Date: Tue, 13 May 2025 12:58:59 +0000
Message-ID: <349641.c2876414033@nixpkgs.nixlore.dev>
In-Reply-To: <349641@nixpkgs.nixlore.dev>
References: <349641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349641#issuecomment-2876414033
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working package expression, but which of these binaries should be installed?
`llama-cli` certainly, but I don't know which other binaries are usually installed.

```
/tmp/nix-build-bitnet-0-unstable-2025-05-08.drv-2/build/source/build/bin
├── llama-baby-llama
├── llama-batched
├── llama-batched-bench
├── llama-bench
├── llama-cli
├── llama-convert-llama2c-to-ggml
├── llama-cvector-generator
├── llama-embedding
├── llama-eval-callback
├── llama-export-lora
├── llama-gbnf-validator
├── llama-gguf
├── llama-gguf-hash
├── llama-gguf-split
├── llama-gritlm
├── llama-imatrix
├── llama-infill
├── llama-llava-cli
├── llama-lookahead
├── llama-lookup
├── llama-lookup-create
├── llama-lookup-merge
├── llama-lookup-stats
├── llama-minicpmv-cli
├── llama-parallel
├── llama-passkey
├── llama-perplexity
├── llama-quantize
├── llama-quantize-stats
├── llama-retrieval
├── llama-save-load-state
├── llama-server
├── llama-simple
├── llama-speculative
└── llama-tokenize
```
