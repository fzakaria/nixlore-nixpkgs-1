From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orange3: fix ModuleNotFoundError pkg_resources
Date: Thu, 29 Feb 2024 17:14:18 +0000
Message-ID: <292201.rc1507923041@nixpkgs.nixlore.dev>
In-Reply-To: <292201.rc1507308278@nixpkgs.nixlore.dev>
References: <292201@nixpkgs.nixlore.dev> <292201.rc1507308278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292201#discussion_r1507923041
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -92,6 +92,7 @@ let
>        pandas
>        pyqtwebengine
>        serverfiles
> +      setuptools

OK
