From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.65.0 -> 1.66.0
Date: Tue, 29 Jul 2025 22:22:30 +0000
Message-ID: <420117.rc2241131238@nixpkgs.nixlore.dev>
In-Reply-To: <420117.patch.e3b2113fc2c0@nixpkgs.nixlore.dev>
References: <420117@nixpkgs.nixlore.dev> <420117.patch.e3b2113fc2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420117#discussion_r2241131238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
> @@ -46,11 +46,11 @@ assert enableJemalloc -> enableApp;
>  
>  stdenv.mkDerivation rec {
>    pname = "nghttp2";
> -  version = "1.65.0";
> +  version = "1.66.0";
>  
>    src = fetchurl {
>      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://github.com/nghttp2/nghttp2/releases/download/v${version}/nghttp2-${version}.tar.bz2";
```
nit
