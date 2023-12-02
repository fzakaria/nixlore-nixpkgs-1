From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xxhash: 3.3.0 -> 3.4.1
Date: Sat, 02 Dec 2023 01:09:37 +0000
Message-ID: <265609.rc1412691776@nixpkgs.nixlore.dev>
In-Reply-To: <265609.patch.5fd2253ed3d9@nixpkgs.nixlore.dev>
References: <265609@nixpkgs.nixlore.dev> <265609.patch.5fd2253ed3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265609#discussion_r1412691776
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xxhash/default.nix b/pkgs/development/python-modules/xxhash/default.nix
> @@ -5,12 +5,12 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "3.3.0";
> +  version = "3.4.1";
>    pname = "xxhash";

Enable the PEP517 build.
