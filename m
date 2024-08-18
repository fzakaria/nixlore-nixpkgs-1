From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.funsor: fix on both linux and darwin
Date: Sun, 18 Aug 2024 07:58:54 +0000
Message-ID: <335471.rc1720918242@nixpkgs.nixlore.dev>
In-Reply-To: <335471.rc1720867147@nixpkgs.nixlore.dev>
References: <335471@nixpkgs.nixlore.dev> <335471.rc1720867147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335471#discussion_r1720918242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -23,7 +28,7 @@
>  buildPythonPackage rec {
>    pname = "funsor";
>    version = "0.4.6";
> -  format = "setuptools";
> +  pyproject = true;

It doesn't seem to require it. Should I add it nonetheless ?
