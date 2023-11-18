From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.restrictedpython: 6.2 -> 7.0
Date: Sat, 18 Nov 2023 12:43:12 +0000
Message-ID: <268256.rc1398203091@nixpkgs.nixlore.dev>
In-Reply-To: <268256.patch.64abcc3ba8ae@nixpkgs.nixlore.dev>
References: <268256@nixpkgs.nixlore.dev> <268256.patch.64abcc3ba8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268256#discussion_r1398203091
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/restrictedpython/default.nix b/pkgs/development/python-modules/restrictedpython/default.nix
> @@ -5,21 +5,26 @@
> [...]
>  buildPythonPackage rec {
>    pname = "restrictedpython";
> -  version = "6.2";
> -  format = "setuptools";
> +  version = "7.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";

https://github.com/zopefoundation/RestrictedPython/blob/7.0/CHANGES.rst#70-2023-11-17
