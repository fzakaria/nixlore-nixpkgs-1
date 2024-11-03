From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfxa: fix build, add missing dependencies
Date: Sun, 03 Nov 2024 10:06:29 +0000
Message-ID: <353315.rc1826946004@nixpkgs.nixlore.dev>
In-Reply-To: <353315.patch.7d3e3f0d6161@nixpkgs.nixlore.dev>
References: <353315@nixpkgs.nixlore.dev> <353315.patch.7d3e3f0d6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353315#discussion_r1826946004
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
> @@ -38,13 +40,15 @@ buildPythonPackage rec {
>      requests
>      setuptools # imports pkg_resources
>      six
> +    hatchling

`hatchling` should go into `build-system`.

https://github.com/mozilla/PyFxA/blob/main/pyproject.toml#L2
