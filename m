From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Fri, 20 Sep 2024 15:41:54 +0000
Message-ID: <343101.rc1768834664@nixpkgs.nixlore.dev>
In-Reply-To: <343101.rc1767545759@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.rc1767545759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1768834664
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
> @@ -0,0 +1,40 @@
> +{
> +  yq-go,
> +  lib,
> +  numpy,
> +  fetchPypi,

No, the pypi earcut package is https://pypi.org/project/earcut/, which points to https://github.com/vojtatom/earcut.py

We could also package mapbox-earcut, but it's not useful for py3dtiles.
