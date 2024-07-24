From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Wed, 24 Jul 2024 13:58:53 +0000
Message-ID: <295646.rc1689871773@nixpkgs.nixlore.dev>
In-Reply-To: <295646.rc1538131644@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.rc1538131644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1689871773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml_0/default.nix b/pkgs/development/python-modules/pydantic-yaml_0/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, nix-update-script
> +, python3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pydantic_yaml_0";

But https://pypi.org/project/pydantic-yaml-0/ doesn't exist.
