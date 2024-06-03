From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmake: 20240301 -> 20240520
Date: Mon, 03 Jun 2024 17:00:03 +0000
Message-ID: <316030.rc1624783664@nixpkgs.nixlore.dev>
In-Reply-To: <316030.patch.894ea3e43997@nixpkgs.nixlore.dev>
References: <316030@nixpkgs.nixlore.dev> <316030.patch.894ea3e43997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316030#discussion_r1624783664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -10,16 +10,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "bmake";
> -  version = "20240301";
> +  version = "20240520";
>  
>    src = fetchurl {
>      url = "http://www.crufty.net/ftp/pub/sjg/bmake-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://www.crufty.net/ftp/pub/sjg/bmake-${finalAttrs.version}.tar.gz";
```
