From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.pyopencl: 2024.2.6 -> 2024.2.7
Date: Wed, 28 Aug 2024 07:32:26 +0000
Message-ID: <337876.rc1734143119@nixpkgs.nixlore.dev>
In-Reply-To: <337876.patch.87b7cfadb37a@nixpkgs.nixlore.dev>
References: <337876@nixpkgs.nixlore.dev> <337876.patch.87b7cfadb37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337876#discussion_r1734143119
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -60,32 +64,29 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [
> -    appdirs
> -    cffi
> -    decorator
> -    mako
> +  dependencies = [
>      numpy

Speaking of `numpy`, could it be this package supports both numpy versions? Perhaps this shouldn't be propagated.

EDIT: Related to https://github.com/NixOS/nixpkgs/pull/327437
