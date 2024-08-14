From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Wed, 14 Aug 2024 11:57:23 +0000
Message-ID: <332385.rc1716797640@nixpkgs.nixlore.dev>
In-Reply-To: <332385.patch.0ec3712f8a3d@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev> <332385.patch.0ec3712f8a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#discussion_r1716797640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -60,16 +60,15 @@ let
> [...]
> +    sha256 = "sha256-pRjZvpds2yAG1FOC1/+xubjWS8P9PLc8picNdS+n9Eg=";
>    };
>  
> -  patches = [ ./0001-Use-command-v-in-favor-of-which.patch
> -              ./0002-Add-Darwin-deps.patch
> +  patches = [ ./0002-Add-Darwin-deps.patch
>                ./0003-Fix-cpp-build.patch
>              ];

```suggestion
  patches = [
    ./0002-Add-Darwin-deps.patch
    ./0003-Fix-cpp-build.patch
  ];
```
