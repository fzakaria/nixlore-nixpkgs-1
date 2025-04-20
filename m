From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.linien-common: fix build
Date: Sun, 20 Apr 2025 18:11:29 +0000
Message-ID: <397157.rc2051780190@nixpkgs.nixlore.dev>
In-Reply-To: <397157.patch.90636fedeea6@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev> <397157.patch.90636fedeea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157#discussion_r2051780190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -101,6 +105,7 @@ buildPythonPackage {
>        pythran
>        pkg-config
>        setuptools
> +      numpy

The rebuilds are because you added `numpy` here.
