From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: init at 4.1.00
Date: Mon, 16 Oct 2023 04:38:46 +0000
Message-ID: <261316.rc1360096346@nixpkgs.nixlore.dev>
In-Reply-To: <261316.r1679081147@nixpkgs.nixlore.dev>
References: <261316@nixpkgs.nixlore.dev> <261316.r1679081147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261316#discussion_r1360096346
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16580,6 +16580,8 @@ with pkgs;
>  
>    koka = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../development/compilers/koka { });
>  
> +  kokkos = callPackage ../development/libraries/kokkos { };

Please move `pkgs/development/libraries/kokkos/default.nix` to  `pkgs/by-name/ko/kokkos/package.nix`.
