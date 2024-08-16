From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Fri, 16 Aug 2024 09:09:50 +0000
Message-ID: <316688.rc1719577393@nixpkgs.nixlore.dev>
In-Reply-To: <316688.patch.efcb6173e893@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev> <316688.patch.efcb6173e893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#discussion_r1719577393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pycairo";
> -  version = "1.26.0";
> +  version = "1.26.1";

This doesn't make sense without changing the hash.
