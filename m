From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: 0.1.13 -> 0.1.14
Date: Mon, 03 Feb 2025 16:05:09 +0000
Message-ID: <370137.rc1939646569@nixpkgs.nixlore.dev>
In-Reply-To: <370137.rc1939603384@nixpkgs.nixlore.dev>
References: <370137@nixpkgs.nixlore.dev> <370137.rc1939603384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370137#discussion_r1939646569
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -8,15 +8,14 @@ with python3Packages;
>  
>  buildPythonPackage rec {
>    pname = "manga-ocr";
> -  version = "0.1.13";
> -  disabled = pythonOlder "3.7";
> +  version = "0.1.14";
>    format = "pyproject";

#379092
