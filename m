From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-redoc-tag: init at 0.1.0
Date: Tue, 06 Feb 2024 20:40:03 +0000
Message-ID: <286788.rc1480512661@nixpkgs.nixlore.dev>
In-Reply-To: <286788.rc1480413987@nixpkgs.nixlore.dev>
References: <286788@nixpkgs.nixlore.dev> <286788.rc1480413987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286788#discussion_r1480512661
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix b/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-redoc-tag";
> +  version = "0.1.0";
> +  format = "setuptools";

I implemented your suggestion. Thanks!
