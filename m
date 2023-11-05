From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connexion: 2.14.2 -> 3.0.1
Date: Sun, 05 Nov 2023 20:24:46 +0000
Message-ID: <262544.rc1382640696@nixpkgs.nixlore.dev>
In-Reply-To: <262544.patch.62754831b643@nixpkgs.nixlore.dev>
References: <262544@nixpkgs.nixlore.dev> <262544.patch.62754831b643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262544#discussion_r1382640696
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -1,70 +1,98 @@
> [...]
>  , testfixtures
>  }:
>  
>  buildPythonPackage rec {
>    pname = "connexion";
> -  version = "2.14.2";
> -  format = "setuptools";
> +  version = "3.0.0a7";

seems that there is now a stable 3.0 release
