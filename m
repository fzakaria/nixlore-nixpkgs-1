From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.websocket-client: 1.6.3 -> 1.6.4
Date: Sat, 02 Dec 2023 01:02:53 +0000
Message-ID: <265613.rc1412690218@nixpkgs.nixlore.dev>
In-Reply-To: <265613.patch.427585915545@nixpkgs.nixlore.dev>
References: <265613@nixpkgs.nixlore.dev> <265613.patch.427585915545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265613#discussion_r1412690218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "websocket-client";
> -  version = "1.6.3";
> +  version = "1.6.4";
>    format = "setuptools";

Enable the PEP517 build
