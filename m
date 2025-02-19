From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiohttp: 3.11.11 -> 3.11.12
Date: Wed, 19 Feb 2025 20:22:48 +0000
Message-ID: <383463.rc1962323775@nixpkgs.nixlore.dev>
In-Reply-To: <383463.rc1962302656@nixpkgs.nixlore.dev>
References: <383463@nixpkgs.nixlore.dev> <383463.rc1962302656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383463#discussion_r1962323775
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -128,6 +127,12 @@ buildPythonPackage rec {
>        "test_close"
>      ];
>  
> +  disabledTestPaths = [
> +    # Imports python-on-whales, which requires dbx (and thus pydantic_1)

Fixed. Thank you.

~~Now I have to sort this out onto staging.~~ Now back onto staging.
