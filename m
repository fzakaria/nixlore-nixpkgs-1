From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.2.1 -> 11.3
Date: Thu, 13 Feb 2025 22:42:13 +0000
Message-ID: <379937.c2657861797@nixpkgs.nixlore.dev>
In-Reply-To: <379937@nixpkgs.nixlore.dev>
References: <379937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379937#issuecomment-2657861797
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, starting PyGhidra fails with:
```
Ghidra was not started with PyGhidra. Python is not available.
```
but I agree, we should merge stuff 1 step at a time.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379937`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
