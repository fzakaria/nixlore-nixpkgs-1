From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pylint: 2.17.5 -> 3.0.1, python311Packages.astroid: 2.15.6 -> 3.0.1, nbqa: 1.7.0 -> 1.7.1
Date: Thu, 30 Nov 2023 20:47:41 +0000
Message-ID: <269847.rc1411245665@nixpkgs.nixlore.dev>
In-Reply-To: <269847.patch.aacbfa10df52@nixpkgs.nixlore.dev>
References: <269847@nixpkgs.nixlore.dev> <269847.patch.aacbfa10df52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269847#discussion_r1411245665
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -16,16 +16,16 @@
>  
>  buildPythonPackage rec {
>    pname = "astroid";
> -  version = "2.15.6"; # Check whether the version is compatible with pylint
> -  format = "pyproject";
> +  version = "3.0.1"; # Check whether the version is compatible with pylint

Does that comment still belong there?
