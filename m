From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Sun, 04 Aug 2024 18:49:54 +0000
Message-ID: <327976.rc1703346988@nixpkgs.nixlore.dev>
In-Reply-To: <327976.rc1699617239@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.rc1699617239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1703346988
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
> @@ -13,16 +13,40 @@
> [...]
>    pname = "pyside2";
> -  version = "5.15.11";
> +  version = "5.15.14";
>  
>    src = fetchurl {
> -    url = "https://download.qt.io/official_releases/QtForPython/pyside2/PySide2-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
> -    sha256 = "sha256-2lZ807eFTSegtK/j6J3osvmLem1XOTvlbx/BP3cPryk=";
> +    url = "https://mirrors.ukfast.co.uk/sites/qt.io/official_releases/QtForPython/pyside2/PySide2-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";

Ah I will swap this back. I had it changed while the default download server was broken.
