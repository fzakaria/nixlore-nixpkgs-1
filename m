From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Fri, 02 Aug 2024 08:01:10 +0000
Message-ID: <328295.c2264804186@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#issuecomment-2264804186
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a vendor dir, we vendor the Cargo.lock

From the x86_64-darwin log

```
error: hash mismatch in fixed-output derivation '/nix/store/k87bba001mi8kb491xjrfdw3aq5mdx9x-source.drv':
         specified: sha256-hthuKGbHKTcv/wDIw9Ltcwl6jXWLhsCyqC76+vQyC5U=
            got:    sha256-lKKU4jzT6ab9Kc8bh3FXpEQ1TEzp7qUca74qyYz5OkY=
```
`sha256-hthuKGbHKTcv/wDIw9Ltcwl6jXWLhsCyqC76+vQyC5U=` matches the hash specified for the source [here](https://github.com/NixOS/nixpkgs/blob/2253a3dfbf564f705c1e07e19f7af1a145806e2c/pkgs/by-name/tu/turbo-unwrapped/package.nix#L29)
