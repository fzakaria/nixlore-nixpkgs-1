From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 13:00:49 +0000
Message-ID: <302040.rc1554583606@nixpkgs.nixlore.dev>
In-Reply-To: <302040.patch.738fe3c1d496@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev> <302040.patch.738fe3c1d496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040#discussion_r1554583606
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "wps-fonts";
> +  version = "2017-08-16";

```suggestion
  version = "0-unstable-2017-08-16";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
