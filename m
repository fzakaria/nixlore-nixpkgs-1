From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: 2.2.0 -> 2.2.2
Date: Fri, 07 Feb 2025 16:28:54 +0000
Message-ID: <379814.c2643407147@nixpkgs.nixlore.dev>
In-Reply-To: <379814@nixpkgs.nixlore.dev>
References: <379814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379814#issuecomment-2643407147
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379814`

---
### `x86_64-darwin`

  :x: 23 packages failed to build:

- base45
- c2nim
- emocli
- hottext
- min
- nim (nim-2_2, nim2)
- nim-atlas
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- nrpl
- preserves-nim
- promexplorer
- snekim
- syndicate_utils
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

  :white_check_mark: 1 package built:

- nim-unwrapped (nim-unwrapped-2, nim-unwrapped-2_2)

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- nrpl

  :x: 4 packages failed to build:

- syndicate_utils
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 19 packages built:

- base45
- c2nim
- emocli
- hottext
- min
- nim (nim-2_2, nim2)
- nim-atlas
- nim-unwrapped (nim-unwrapped-2, nim-unwrapped-2_2)
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- preserves-nim
- promexplorer
- snekim
- tridactyl-native
