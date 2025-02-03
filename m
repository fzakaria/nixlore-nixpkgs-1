From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Mon, 03 Feb 2025 12:13:08 +0000
Message-ID: <377954.c2630777964@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#issuecomment-2630777964
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait do we even have an active ghcjs cross job for reflex-dom? Maybe we keep it disabled until the warning is fixed?

Apparently not

https://github.com/NixOS/nixpkgs/blob/2ed03ff2200e2233ecab11fda22f3e05f8db7bff/pkgs/top-level/release-cross.nix#L197-L202

I think at this point what we want is to switch this to `haskell.packages.ghc912` or at least `ghc910` and add miso/reflex-dom to it?
