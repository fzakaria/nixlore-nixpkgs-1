From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.openusd: 25.02a -> 25.05; opensubdiv: fix static target path
Date: Sat, 17 May 2025 18:58:24 +0000
Message-ID: <408041.rc2094188880@nixpkgs.nixlore.dev>
In-Reply-To: <408041.patch.cb681b5810d9@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev> <408041.patch.cb681b5810d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041#discussion_r2094188880
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -69,8 +69,8 @@ buildPythonPackage rec {
>      (fetchpatch {
>        name = "port-to-embree-4.patch";
>        # https://github.com/PixarAnimationStudios/OpenUSD/pull/2266
> -      url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/a07a6b4d1da19bfc499db49641d74fb7c1a71e9b.patch?full_index=1";
> -      hash = "sha256-Gww6Ll2nKwpcxMY9lnf5BZ3eqUWz1rik9P3mPKDOf+Y=";
> +      url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/9ea3bc1ab550ec46c426dab04292d9667ccd2518.patch";

```suggestion
      url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/9ea3bc1ab550ec46c426dab04292d9667ccd2518.patch?full_index=1";
```
