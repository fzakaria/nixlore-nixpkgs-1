From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyasn1: 0.5.0 -> 0.5.1
Date: Sat, 02 Dec 2023 02:43:22 +0000
Message-ID: <271238.rc1412706258@nixpkgs.nixlore.dev>
In-Reply-To: <271238.patch.41283bec0893@nixpkgs.nixlore.dev>
References: <271238@nixpkgs.nixlore.dev> <271238.patch.41283bec0893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271238#discussion_r1412706258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyasn1/default.nix b/pkgs/development/python-modules/pyasn1/default.nix
> @@ -6,14 +6,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyasn1";
> -  version = "0.5.0";
> +  version = "0.5.1";
>    format = "setuptools";

Enable PEP517 builder.
