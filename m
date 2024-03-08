From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 2.2.0 -> 2.4.2
Date: Fri, 08 Mar 2024 09:08:24 +0000
Message-ID: <292727.rc1517441495@nixpkgs.nixlore.dev>
In-Reply-To: <292727.patch.dc652baaf29c@nixpkgs.nixlore.dev>
References: <292727@nixpkgs.nixlore.dev> <292727.patch.dc652baaf29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292727#discussion_r1517441495
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon-spin/default.nix b/pkgs/development/tools/fermyon-spin/default.nix
> @@ -17,15 +17,15 @@ let
>    }.${system} or (throw "Unsupported system: ${system}");
>  
>    packageHash = {
> -    x86_64-linux = "sha256-Y0Inew0PncpnEpdLWtl/85t93eGSRewKh5mvGnn+yck=";
> +    x86_64-linux = "sha256-dyjWkTYHuvWmchURgkMnfkDM4hqCpTBVLxCoz7IvdDI=";
>      aarch64-linux = "sha256-HEm3TaLeaws8G73CU9BmxeplQdeF9nQbBSnbctaVhqI=";
>      x86_64-darwin = "sha256-mlshpN/4Od4qrXiqIEYo7G84Dtb+tp2nK2VnrRG2rto=";
>      aarch64-darwin = "sha256-aJH/vOidj0vbkttGDgelaAC/dMYguQPLjxl+V3pOVzI=";

Uh-oh.
