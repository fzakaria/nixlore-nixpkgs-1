From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt5-sip: 12.15.0 -> 12.17.0
Date: Sat, 15 Mar 2025 11:14:54 +0000
Message-ID: <389540.rc1996778308@nixpkgs.nixlore.dev>
In-Reply-To: <389540.rc1995314536@nixpkgs.nixlore.dev>
References: <389540@nixpkgs.nixlore.dev> <389540.rc1995314536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389540#discussion_r1996778308
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
> @@ -7,12 +7,12 @@
> [...]
> +  version = "12.16.1";
>  
>    src = fetchPypi {
> -    pname = "PyQt5_sip";
> +    pname = "pyqt5_sip";
>      inherit version;
> -    hash = "sha256-0j/fzzY7XO3Z05+KnFcQ59UoBPWwiljpHGOLNur8twI=";
> +    hash = "sha256-jIMfi2GYEaMjadcjOfqlCuU6lj9f36TXH4RcY+lnMSU=";

Thanks, I know about `12.17.0` but I am not sure about compatibility with our [pyqt5](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyqt/5.x.nix) and [sip](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/sip/default.nix) version. That's why I chose to move in smaller steps.
