From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orange3: fix ModuleNotFoundError pkg_resources
Date: Tue, 05 Mar 2024 20:06:59 +0000
Message-ID: <292201.rc1513424270@nixpkgs.nixlore.dev>
In-Reply-To: <292201.patch.5e00e168e2dc@nixpkgs.nixlore.dev>
References: <292201@nixpkgs.nixlore.dev> <292201.patch.5e00e168e2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292201#discussion_r1513424270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -69,7 +69,6 @@ let
>        oldest-supported-numpy
>        qt5.wrapQtAppsHook
>        recommonmark
> -      setuptools

We should change `format = "setuptools"` to `pyproject = true` and add this line back
