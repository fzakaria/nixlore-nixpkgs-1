From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.0 -> 0.17.1
Date: Sat, 16 Mar 2024 15:33:51 +0000
Message-ID: <295744.rc1527190126@nixpkgs.nixlore.dev>
In-Reply-To: <295744.rc1524092198@nixpkgs.nixlore.dev>
References: <295744@nixpkgs.nixlore.dev> <295744.rc1524092198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295744#discussion_r1527190126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -31,7 +31,7 @@
>  
>  buildPythonPackage rec {
>    pname = "arviz";
> -  version = "0.17.0";
> +  version = "0.17.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

@GaetanLepage You're right, the minimum was only raised in upstream's main branch.
