From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] crystal: 1.11 -> 1.14
Date: Thu, 11 Apr 2024 08:12:24 +0000
Message-ID: <303173.c2049162658@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173#issuecomment-2049162658
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also now fixed crystalline by making sure to pick the same version of llvm. And I've patched a type error in invidious that I would assume they'll get to eventually in a new version and nixpkgs can drop that small patch when it updates to a newer version of invidious.

The `collision` package, however, I can't get to work. There is an error generated while running its Makefile that is from `gi-crystal`. No combination of pinning back to previous versions of crystal for either `collision` and/or `gi-crystal` seems to fix it, so I've marked it as broken for now.

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- collision
- rtfm

  23 packages built:

- ameba
- amqpcat
- blahaj
- crystal (crystal_1_12)
- crystal.bin (crystal_1_12.bin)
- crystal.lib (crystal_1_12.lib)
- crystal2nix
- crystal_1_11
- crystal_1_11.bin
- crystal_1_11.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- scry
- shards (shards_0_17)
- thicket
- tijolo
- tmuxPlugins.fingers
