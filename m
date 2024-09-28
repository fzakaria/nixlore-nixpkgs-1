From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: 0.1.11 -> 0.1.12
Date: Sat, 28 Sep 2024 21:01:30 +0000
Message-ID: <345145.rc1779755130@nixpkgs.nixlore.dev>
In-Reply-To: <345145.rc1779753937@nixpkgs.nixlore.dev>
References: <345145@nixpkgs.nixlore.dev> <345145.rc1779753937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345145#discussion_r1779755130
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -1,48 +1,30 @@
> [...]
> +  python3Packages,
>  }:
> +
> +with python3Packages;
> +
>  buildPythonPackage rec {
>    pname = "manga-ocr";
>    version = "0.1.11";

ah right, nice catch!
