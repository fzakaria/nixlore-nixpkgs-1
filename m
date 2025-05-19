From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-lenses: build with required version of Cabal
Date: Mon, 19 May 2025 10:59:46 +0000
Message-ID: <406549.rc2095447262@nixpkgs.nixlore.dev>
In-Reply-To: <406549.rc2089617435@nixpkgs.nixlore.dev>
References: <406549@nixpkgs.nixlore.dev> <406549.rc2089617435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406549#discussion_r2095447262
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -650,7 +650,6 @@ broken-packages:
>    - cabal-install-ghc72 # failure in job https://hydra.nixos.org/build/233246160 at 2023-09-02
>    - cabal-install-ghc74 # failure in job https://hydra.nixos.org/build/233226625 at 2023-09-02
>    - cabalish # failure in job https://hydra.nixos.org/build/233193578 at 2023-09-02
> -  - cabal-lenses # failure in job https://hydra.nixos.org/build/233247565 at 2023-09-02

I would say doing this on master is probably fine. But especially if this goes to master running that script is mandatory for this to be useful.
