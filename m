From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt5-sip: 12.15.0 -> 12.17.0
Date: Fri, 14 Mar 2025 10:36:12 +0000
Message-ID: <389540.rc1995314536@nixpkgs.nixlore.dev>
In-Reply-To: <389540.patch.371b90da15dc@nixpkgs.nixlore.dev>
References: <389540@nixpkgs.nixlore.dev> <389540.patch.371b90da15dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389540#discussion_r1995314536
X-GitHub-Login: mjoerg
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

```suggestion
    hash = "sha256-aC2tzb0iOa+f3AwGKOJ3a4IOEovsiLSbjWkv5oL5C08=";
```
