From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.refery: init at 2.1.0 and maintainers: add rostan-t
Date: Tue, 16 Jan 2024 08:00:56 +0000
Message-ID: <280798.rc1453048819@nixpkgs.nixlore.dev>
In-Reply-To: <280798.rc1451660364@nixpkgs.nixlore.dev>
References: <280798@nixpkgs.nixlore.dev> <280798.rc1451660364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280798#discussion_r1453048819
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refery/default.nix b/pkgs/development/python-modules/refery/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "refery";
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {

IIRC, fetching from PyPI means you're fetching the pre-built files (`*.whl`) instead of the source files; similar to fetching pre-built app images or jar files.
