From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pikepdf: 8.4.0 -> 8.7.1
Date: Sat, 02 Dec 2023 03:01:54 +0000
Message-ID: <269802.rc1412710343@nixpkgs.nixlore.dev>
In-Reply-To: <269802.patch.feee82bbd5f7@nixpkgs.nixlore.dev>
References: <269802@nixpkgs.nixlore.dev> <269802.patch.feee82bbd5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269802#discussion_r1412710343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -31,7 +31,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ocrmypdf";
> -  version = "15.4.0";
> +  version = "15.4.3";

Enable the PEP517 build here. No format means `python setup.py install`, which is deprecated.
