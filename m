From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [haskell-updates] haskellPackages: LTS 23.17 -> 23.19
Date: Wed, 23 Apr 2025 11:10:27 +0000
Message-ID: <400861.rc2055818186@nixpkgs.nixlore.dev>
In-Reply-To: <400861.rc2055801396@nixpkgs.nixlore.dev>
References: <400861@nixpkgs.nixlore.dev> <400861.rc2055801396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400861#discussion_r2055818186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -117,6 +117,7 @@ extra-packages:
>    - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
>    - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
>    - weeder == 2.4.*                     # 2023-02-02: preserve for GHC 9.2.*
> +  - hpack == 0.38.0                     # 2025-04-23: preserve for stack == 3.5.1

Done, note that it seems that Cabal*/ghc-lib* is a little bit out of order, but probably not a concern.
