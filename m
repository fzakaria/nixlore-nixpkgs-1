From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt5-sip: 12.15.0 -> 12.17.0
Date: Sun, 16 Mar 2025 20:43:11 +0000
Message-ID: <389540.rc1997703406@nixpkgs.nixlore.dev>
In-Reply-To: <389540.patch.371b90da15dc@nixpkgs.nixlore.dev>
References: <389540@nixpkgs.nixlore.dev> <389540.patch.371b90da15dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389540#discussion_r1997703406
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
> @@ -7,12 +7,12 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pyqt5-sip";
> -  version = "12.15.0";
> +  version = "12.17.0";
>  
>    src = fetchPypi {
> -    pname = "PyQt5_sip";
> +    pname = "pyqt5_sip";

We need and entry in aliases.nix right? otherwise LGTM
