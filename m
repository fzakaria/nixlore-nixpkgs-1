From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-lenses: build with required version of Cabal
Date: Wed, 14 May 2025 19:38:13 +0000
Message-ID: <406549.rc2089617435@nixpkgs.nixlore.dev>
In-Reply-To: <406549.patch.95d01d9e6c50@nixpkgs.nixlore.dev>
References: <406549@nixpkgs.nixlore.dev> <406549.patch.95d01d9e6c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406549#discussion_r2089617435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -650,7 +650,6 @@ broken-packages:
>    - cabal-install-ghc72 # failure in job https://hydra.nixos.org/build/233246160 at 2023-09-02
>    - cabal-install-ghc74 # failure in job https://hydra.nixos.org/build/233226625 at 2023-09-02
>    - cabalish # failure in job https://hydra.nixos.org/build/233193578 at 2023-09-02
> -  - cabal-lenses # failure in job https://hydra.nixos.org/build/233247565 at 2023-09-02

This will not unbreak the package, yet - you'll need to run `maintainers/scripts/haskell/regnerate-hackage-packages.sh` to do so.

This should ideally be done in a PR towards `haskell-updates`, though.
