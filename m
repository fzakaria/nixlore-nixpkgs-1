From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Sat, 26 Apr 2025 11:56:44 +0000
Message-ID: <401552.rc2061269633@nixpkgs.nixlore.dev>
In-Reply-To: <401552.rc2061255989@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev> <401552.rc2061255989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#discussion_r2061269633
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -13,7 +13,6 @@ broken-packages:
>    - AbortT-transformers # failure in job https://hydra.nixos.org/build/233210345 at 2023-09-02
>    - abt # failure in job https://hydra.nixos.org/build/233201301 at 2023-09-02
>    - AC-BuildPlatform # failure in job https://hydra.nixos.org/build/233219130 at 2023-09-02
> -  - accelerate # failure in job https://hydra.nixos.org/build/233198907 at 2023-09-02

I ran it again without error and this unbroke some more reverse dependencies. See 283799cd6f0aee63dea3f7eafd5ca1405dfe25ce.
