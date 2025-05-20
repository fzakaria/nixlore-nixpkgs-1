From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-lenses: build with required version of Cabal
Date: Tue, 20 May 2025 15:17:29 +0000
Message-ID: <406549.rc2098250929@nixpkgs.nixlore.dev>
In-Reply-To: <406549.rc2089617435@nixpkgs.nixlore.dev>
References: <406549@nixpkgs.nixlore.dev> <406549.rc2089617435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406549#discussion_r2098250929
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -650,7 +650,6 @@ broken-packages:
>    - cabal-install-ghc72 # failure in job https://hydra.nixos.org/build/233246160 at 2023-09-02
>    - cabal-install-ghc74 # failure in job https://hydra.nixos.org/build/233226625 at 2023-09-02
>    - cabalish # failure in job https://hydra.nixos.org/build/233193578 at 2023-09-02
> -  - cabal-lenses # failure in job https://hydra.nixos.org/build/233247565 at 2023-09-02

BTW, It's a pity that nixpkgs is still stuck on Cabal 3.10 as the default version of Cabal, since this is now quite a long way behind the curve. What else would need to change for this to change?
