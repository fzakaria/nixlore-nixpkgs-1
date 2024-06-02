From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: init at version 0.2.4
Date: Sun, 02 Jun 2024 21:50:30 +0000
Message-ID: <311589.rc1623658433@nixpkgs.nixlore.dev>
In-Reply-To: <311589.patch.24b73ab42999@nixpkgs.nixlore.dev>
References: <311589@nixpkgs.nixlore.dev> <311589.patch.24b73ab42999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311589#discussion_r1623658433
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

Can we set pyproject = true or at least format = "setuptools";?
