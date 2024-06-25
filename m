From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: init at version 0.2.4
Date: Tue, 25 Jun 2024 22:44:03 +0000
Message-ID: <311589.rc1653659749@nixpkgs.nixlore.dev>
In-Reply-To: <311589.rc1623658433@nixpkgs.nixlore.dev>
References: <311589@nixpkgs.nixlore.dev> <311589.rc1623658433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311589#discussion_r1653659749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-multiversion/default.nix b/pkgs/development/python-modules/sphinx-multiversion/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, sphinx
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-multiversion";
> +  version = "0.2.4";
> +

Did you try it? pyproject fallsback to support setup.cfg/py IIRC
