From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: pin to 20.*
Date: Fri, 11 Jul 2025 06:54:33 +0000
Message-ID: <424175.rc2199803530@nixpkgs.nixlore.dev>
In-Reply-To: <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
References: <424175@nixpkgs.nixlore.dev> <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424175#discussion_r2199803530
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -37,6 +37,8 @@ default-package-overrides:
>    - hsc3 < 0.21
>    # 2024-12-31: last version that's compatible with GHC < 9.9
>    - htree < 0.2.0.0
> +  # 2025-07-10: use latest released version of LLVM
> +  - llvm-ffi == 20.*

I started to look into this yesterday and came to the same conclusion.
