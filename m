From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 24 Jan 2025 21:30:01 +0000
Message-ID: <371032.c2613410577@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2613410577
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [nix-tree](https://hydra.nixos.org/eval/1811086?filter=nix-tree) @utdemir
> [[🐧❌]](https://hydra.nixos.org/build/285578360) [toplevel](https://hydra.nixos.org/eval/1811086?filter=nix-tree)
> [[🐧❌]](https://hydra.nixos.org/build/285578212) [haskellPackages](https://hydra.nixos.org/eval/1811086?filter=haskellPackages.nix-tree)

I just released `nix-tree` version `0.6.1` on Hackage. Which removes the `brick` upper bound that was causing the failures. I tested the build with brick version `2.4` that is default on this package set, and also `2.7` which is available as `brick_2_7`.

So hopefully it should be fixed when we pull from Hackage again, and hopefully will be fine for the next release as well.
