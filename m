From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.websockets: 11.0.3 -> 12.0
Date: Sat, 02 Dec 2023 01:02:20 +0000
Message-ID: <265612.rc1412690078@nixpkgs.nixlore.dev>
In-Reply-To: <265612.patch.334c7402bce7@nixpkgs.nixlore.dev>
References: <265612@nixpkgs.nixlore.dev> <265612.patch.334c7402bce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265612#discussion_r1412690078
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
> @@ -8,16 +8,16 @@
>  
>  buildPythonPackage rec {
>    pname = "websockets";
> -  version = "11.0.3";
> +  version = "12.0";
>    format = "setuptools";

Enable the PEP517 build.
