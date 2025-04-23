From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [haskell-updates] haskellPackages: LTS 23.17 -> 23.19
Date: Wed, 23 Apr 2025 10:59:49 +0000
Message-ID: <400861.rc2055801396@nixpkgs.nixlore.dev>
In-Reply-To: <400861.patch.50b07fb28bb8@nixpkgs.nixlore.dev>
References: <400861@nixpkgs.nixlore.dev> <400861.patch.50b07fb28bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400861#discussion_r2055801396
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -117,6 +117,7 @@ extra-packages:
>    - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
>    - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
>    - weeder == 2.4.*                     # 2023-02-02: preserve for GHC 9.2.*
> +  - hpack == 0.38.0                     # 2025-04-23: preserve for stack == 3.5.1

The list is sorted by name now, let's keep it that way - makes tracking different versions of the same dependency easier later on.
