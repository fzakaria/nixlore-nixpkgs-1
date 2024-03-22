From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault, vault-bin: 1.15.5 -> 1.15.6
Date: Fri, 22 Mar 2024 22:08:46 +0000
Message-ID: <292848.c2016003579@nixpkgs.nixlore.dev>
In-Reply-To: <292848@nixpkgs.nixlore.dev>
References: <292848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292848#issuecomment-2016003579
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't end up with the same hash for `vendorHash` when I try to build `vault`:

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure 'github:NixOS/nixpkgs?ref=nixos-unstable#vault'
error: hash mismatch in fixed-output derivation '/nix/store/ja3s1qlx3p23i7awymfvm7yf9h492kx7-vault-1.15.6-go-modules.drv':
         specified: sha256-SYGqlLCA7T4MhRlOVBSYnZdZ2+WuJvmmHw3MdnfoezM=
            got:    sha256-97/nNRwTJnoW1gRvWhdsO36TuLdGTX67o0oTiGMotrs=
error: 1 dependencies of derivation '/nix/store/bvgq4agqgghadzgdjrcis9qb4jwz8c8g-vault-1.15.6.drv' failed to build
```
