From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: bump java source option
Date: Mon, 11 Mar 2024 19:26:34 +0000
Message-ID: <295070.rc1520313395@nixpkgs.nixlore.dev>
In-Reply-To: <295070.patch.f35a9d27073e@nixpkgs.nixlore.dev>
References: <295070@nixpkgs.nixlore.dev> <295070.patch.f35a9d27073e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295070#discussion_r1520313395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -88,6 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-R9VLof13OXPbWGHOG1Q4WZWSPoF739C6WuNWxoIwKTw=";
>    };
>  
> +  patches = [
> +    # bump java source option to fix build with JDK 21
> +    (fetchpatch {
> +      url = "https://github.com/OSGeo/gdal/commit/ca2eb4130750b0e6365f738a5f8ff77081f5c5bb.patch";
> +      sha256 = "sha256-wShYm9yA7twJR72co+Tvf/IuYXqbI0OrjWl0uqC3bwo=";

```suggestion
      hash = "sha256-wShYm9yA7twJR72co+Tvf/IuYXqbI0OrjWl0uqC3bwo=";
```
