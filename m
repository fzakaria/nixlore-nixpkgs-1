From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 20:10:02 +0000
Message-ID: <340573.rc1749345099@nixpkgs.nixlore.dev>
In-Reply-To: <340573.patch.c88b7c42be37@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev> <340573.patch.c88b7c42be37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#discussion_r1749345099
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
> @@ -12,7 +12,7 @@
>    pytestCheckHook,
>    pytest-mock,
>    pyvisa-sim,
> -  stdenv,
> +  stdenvNoCC,

stdenv is already a dependency of buildPythonPackage
