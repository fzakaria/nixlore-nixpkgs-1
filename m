From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.49.0 -> 0.51.0
Date: Wed, 14 May 2025 17:52:33 +0000
Message-ID: <407079.rc2089454499@nixpkgs.nixlore.dev>
In-Reply-To: <407079.rc2089426852@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev> <407079.rc2089426852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079#discussion_r2089454499
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -15,9 +15,9 @@
>    pytest-asyncio,
>    pytestCheckHook,
>    pythonAtLeast,
> -  pythonOlder,
>    respx,
>    sniffio,
> +  stdenvNoCC,

I've been taken to task for using `stdenv` in a Python derivation ("we don't need it pulling C in to the enclosure"). In any case, this becomes moot with the package update that obviates the need for the python 3.13 tests.
