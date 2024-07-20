From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pykeepass: fix No module found pkg_resources
Date: Sat, 20 Jul 2024 20:07:09 +0000
Message-ID: <328675.rc1685528951@nixpkgs.nixlore.dev>
In-Reply-To: <328675.patch.7643fc8a10e2@nixpkgs.nixlore.dev>
References: <328675@nixpkgs.nixlore.dev> <328675.patch.7643fc8a10e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328675#discussion_r1685528951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
> @@ -26,6 +26,7 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    dependencies = [
> +    setuptools

Please sort the dependencies alphabetically.
