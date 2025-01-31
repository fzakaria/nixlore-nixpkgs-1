From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdfium2: pin to git revision
Date: Fri, 31 Jan 2025 23:16:44 +0000
Message-ID: <378177.rc1938079788@nixpkgs.nixlore.dev>
In-Reply-To: <378177.patch.317696ace280@nixpkgs.nixlore.dev>
References: <378177@nixpkgs.nixlore.dev> <378177.patch.317696ace280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378177#discussion_r1938079788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    fetchzip,
>    stdenv,
> +  python3Packages,
>  }:
>  let
>    version = "6968";

```suggestion
  # also update rev of headers in python3Packages.pypdfium2
  version = "6968";
```
