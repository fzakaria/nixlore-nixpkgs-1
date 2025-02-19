From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.3 -> 11.3.1
Date: Wed, 19 Feb 2025 23:30:07 +0000
Message-ID: <383479.c2670005769@nixpkgs.nixlore.dev>
In-Reply-To: <383479@nixpkgs.nixlore.dev>
References: <383479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383479#issuecomment-2670005769
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383479`

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

  :white_check_mark: 2 packages built:

- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts
