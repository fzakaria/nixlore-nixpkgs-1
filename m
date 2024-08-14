From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Wed, 14 Aug 2024 11:57:12 +0000
Message-ID: <332385.rc1716797420@nixpkgs.nixlore.dev>
In-Reply-To: <332385.patch.0ec3712f8a3d@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev> <332385.patch.0ec3712f8a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#discussion_r1716797420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -60,16 +60,15 @@ let
> [...]
> -  version = "1.23.6";
> +  version = "1.24.8";
>    pname = "mupdf";
>  
>    src = fetchurl {
>      url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
> -    sha256 = "sha256-rBHrhZ3UBEiOUVPNyWUbtDQeW6r007Pyfir8gvmq3Ck=";
> +    sha256 = "sha256-pRjZvpds2yAG1FOC1/+xubjWS8P9PLc8picNdS+n9Eg=";

```suggestion
    hash = "sha256-pRjZvpds2yAG1FOC1/+xubjWS8P9PLc8picNdS+n9Eg=";
```
