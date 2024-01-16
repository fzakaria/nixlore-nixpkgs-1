From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.refery: init at 2.1.0 and maintainers: add rostan-t
Date: Tue, 16 Jan 2024 04:22:05 +0000
Message-ID: <280798.rc1452912159@nixpkgs.nixlore.dev>
In-Reply-To: <280798.rc1451660364@nixpkgs.nixlore.dev>
References: <280798@nixpkgs.nixlore.dev> <280798.rc1451660364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280798#discussion_r1452912159
X-GitHub-Login: Janik-Haag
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

What do you mean with building from source, the only difference between fetching the src from pypi or github is that github includes tests, but it doesn't matter since the package doesn't have any. And since python interpreted anyways there isn't really a building from source.
