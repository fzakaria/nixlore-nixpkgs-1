From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf: 0.11.1 -> 2.0.0, cpptrace: 0.8.3 -> 1.0.1
Date: Thu, 19 Jun 2025 19:23:43 +0000
Message-ID: <418194.c2988968268@nixpkgs.nixlore.dev>
In-Reply-To: <418194@nixpkgs.nixlore.dev>
References: <418194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418194#issuecomment-2988968268
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418194`
Commit: `0bb4a5ea7f3a2af15d37ae5f136a1ad2581b129c`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- apitrace
- cpptrace
- ctypes_sh
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- dwarfs
- elf-dissector
- gearlever
- libdwarf
- libdwarf.dev
- libdwarf.lib
- vengi-tools

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vengi-tools

  :white_check_mark: 5 packages built:

- cpptrace
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- libdwarf
- libdwarf.dev
- libdwarf.lib

`vengi-tools` fails to build same as on master https://hydra.nixos.org/build/300543041/nixlog/1.
