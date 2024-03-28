From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.kornia: 0.7.1 -> 0.7.2
Date: Thu, 28 Mar 2024 15:15:56 +0000
Message-ID: <297876.rc1543154631@nixpkgs.nixlore.dev>
In-Reply-To: <297876.rc1534852342@nixpkgs.nixlore.dev>
References: <297876@nixpkgs.nixlore.dev> <297876.rc1534852342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297876#discussion_r1543154631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
> @@ -4,11 +4,12 @@
> [...]
> +, kornia-rs
>  }:
>  
>  buildPythonPackage rec {
>    pname = "kornia";
> -  version = "0.7.1";
> +  version = "0.7.2";
>    format = "pyproject";

Still unfixed.
