From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 15:59:10 +0000
Message-ID: <327955.rc1685769008@nixpkgs.nixlore.dev>
In-Reply-To: <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685769008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  python,
> +  cffi,
> +  clingo,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  inherit (clingo) pname version src;

https://github.com/potassco/clingo/blob/master/libpyclingo/setup.py#L6

The package name for that source dir would be `clingo-cffi-system`. Are you sure this is the package you intend to package?
