From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 09:53:43 +0000
Message-ID: <374977.rc1923402261@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.27490dc932ac@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.27490dc932ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1923402261
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picologging/default.nix b/pkgs/development/python-modules/picologging/default.nix
> @@ -25,6 +25,11 @@ buildPythonPackage rec {
>      hash = "sha256-t75D7aNKAifzeCPwtyKp8LoiXtbbXspRFYnsI0gx+V4=";
>    };
>  
> +  patches = [
> +    # For python 313
> +    ./pr-212.patch

is there a merge request upstream? If yes (it should be), please put the link here, so that next person will be able to easily track if this is still needed.
