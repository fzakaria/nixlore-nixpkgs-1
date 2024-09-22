From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.1.0 -> 3.1.6
Date: Sun, 22 Sep 2024 11:01:34 +0000
Message-ID: <343124.rc1770523094@nixpkgs.nixlore.dev>
In-Reply-To: <343124.patch.b4ea557ecce1@nixpkgs.nixlore.dev>
References: <343124@nixpkgs.nixlore.dev> <343124.patch.b4ea557ecce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343124#discussion_r1770523094
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -139,6 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    desktopItems = [ desktopEntry ];
>  
> +  passthru = {
> +    inherit (finalAttrs.kernel) goModules; # this tricks nix-update into also updating the kernel goModules FOD

TIL
