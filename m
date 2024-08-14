From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: init at version 0.2.4
Date: Wed, 14 Aug 2024 07:26:55 +0000
Message-ID: <311589.rc1716435480@nixpkgs.nixlore.dev>
In-Reply-To: <311589.rc1623658433@nixpkgs.nixlore.dev>
References: <311589@nixpkgs.nixlore.dev> <311589.rc1623658433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311589#discussion_r1716435480
X-GitHub-Login: Cynerd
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

@SuperSandro2000 ping on this please?
