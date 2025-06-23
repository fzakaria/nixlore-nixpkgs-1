From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bundlewrap: 4.22.0 -> 4.23.1
Date: Mon, 23 Jun 2025 05:09:12 +0000
Message-ID: <419159.rc2160727310@nixpkgs.nixlore.dev>
In-Reply-To: <419159.patch.3beaf2007511@nixpkgs.nixlore.dev>
References: <419159@nixpkgs.nixlore.dev> <419159.patch.3beaf2007511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419159#discussion_r2160727310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "bundlewrap";
> -  version = "4.22.0";
> +  version = "4.23.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

remove
