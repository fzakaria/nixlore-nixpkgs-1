From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 05:14:53 +0000
Message-ID: <264965.rc1381168058@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1381127419@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1381127419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381168058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -21,20 +22,21 @@ in buildPythonPackage rec {
> [...]
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [
>      pkg-config
>      qmake
> -    sip
> +    buildPackages.python3Packages.sip

:rage: :rage: :rage:  I hate splicing. :rage: :rage: :rage:
