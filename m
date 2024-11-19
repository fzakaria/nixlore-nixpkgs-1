From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Tue, 19 Nov 2024 23:50:13 +0000
Message-ID: <354279.rc1849311033@nixpkgs.nixlore.dev>
In-Reply-To: <354279.rc1847889388@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.rc1847889388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1849311033
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -17,12 +18,14 @@
>  
>  buildPythonPackage rec {
>    pname = "orange-widget-base";
> -  version = "4.24.0";
> +  version = "4.25.0";
>    format = "setuptools";

Nice catch,  I forgot that
