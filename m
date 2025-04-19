From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barebox: drop
Date: Sat, 19 Apr 2025 09:57:17 +0000
Message-ID: <399894.rc2051443897@nixpkgs.nixlore.dev>
In-Reply-To: <399894.patch.0a94677daada@nixpkgs.nixlore.dev>
References: <399894@nixpkgs.nixlore.dev> <399894.patch.0a94677daada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399894#discussion_r2051443897
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13290,12 +13290,6 @@ with pkgs;
>      ubootWandboard
>      ;
>  
> -  # Upstream Barebox:
> -  inherit (callPackage ../misc/barebox { })
> -    buildBarebox
> -    bareboxTools

Please add alias in `pkgs/top-level/aliases.nix`
