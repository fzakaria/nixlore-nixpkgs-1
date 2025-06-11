From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Wed, 11 Jun 2025 15:00:19 +0000
Message-ID: <415434.c2963178215@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2963178215
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command gave me a working shell where I could import `microlens` stuff and run some simple expressions:
```
nom shell --impure --expr '(builtins.getFlake "github:9999years/nixpkgs/fix-ghc-with-packages").legacyPackages.aarch64-darwin.haskellPackages.ghcWithPackages(p: [p.microlens])'
```
