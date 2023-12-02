From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.responses: 0.23.3 -> 0.24.0
Date: Sat, 02 Dec 2023 01:02:35 +0000
Message-ID: <265338.rc1412690144@nixpkgs.nixlore.dev>
In-Reply-To: <265338.patch.6eed048cc5fb@nixpkgs.nixlore.dev>
References: <265338@nixpkgs.nixlore.dev> <265338.patch.6eed048cc5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265338#discussion_r1412690144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
> @@ -11,24 +11,23 @@
> [...]
>  , urllib3
>  }:
>  
>  buildPythonPackage rec {
>    pname = "responses";
> -  version = "0.23.3";
> +  version = "0.24.0";
>    format = "setuptools";

Enable the PEP517 build.
