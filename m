From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-shana: switch from buildrustpackage to mkderivation
Date: Thu, 27 Mar 2025 08:16:46 +0000
Message-ID: <393432.rc2015904046@nixpkgs.nixlore.dev>
In-Reply-To: <393432.patch.4ee09236c5db@nixpkgs.nixlore.dev>
References: <393432@nixpkgs.nixlore.dev> <393432.patch.4ee09236c5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393432#discussion_r2015904046
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix
> @@ -18,29 +21,32 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-9uie6VFyi7sO8DbthUTgpEc68MvvLA+bUwyV/DSpKkE=";
>    };
>  
> +  useFetchCargoVendor = true;
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-oPFUQI8cRqIMGA6+apYjxJZzdeKOhhlEhiFAaUS7F1Y=";

```suggestion
    hash = "sha256-f9kfCoH0YHVzzZC4rChJgz0yQqVVAYR7Gpa6HuXhQZY=";
```
