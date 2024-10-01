From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: init at version 0.2.4
Date: Tue, 01 Oct 2024 14:05:52 +0000
Message-ID: <311589.rc1782933765@nixpkgs.nixlore.dev>
In-Reply-To: <311589.rc1623658433@nixpkgs.nixlore.dev>
References: <311589@nixpkgs.nixlore.dev> <311589.rc1623658433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311589#discussion_r1782933765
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

It is done. @SuperSandro2000 it should be ready for review.
