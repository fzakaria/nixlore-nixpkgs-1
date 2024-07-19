From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.distutils: init at 0.70.0
Date: Fri, 19 Jul 2024 10:13:31 +0000
Message-ID: <328379.rc1684165993@nixpkgs.nixlore.dev>
In-Reply-To: <328379@nixpkgs.nixlore.dev>
References: <328379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328379#discussion_r1684165993
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-distutils/default.nix b/pkgs/development/python-modules/standard-distutils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "standard-distutils";

I would be more comfortable to use a more official source https://github.com/pypa/distutils, that is the source for the `distutils` that `setuptools` offer.
