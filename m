From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttop: 1.2.8 -> 1.5.2
Date: Thu, 10 Oct 2024 09:44:32 +0000
Message-ID: <347577.rc1795079088@nixpkgs.nixlore.dev>
In-Reply-To: <347577.rc1795062809@nixpkgs.nixlore.dev>
References: <347577@nixpkgs.nixlore.dev> <347577.rc1795062809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347577#discussion_r1795079088
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttop/package.nix b/pkgs/by-name/tt/ttop/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.5.2";
>  
>    src = fetchFromGitHub {
>      owner = "inv2004";
>      repo = "ttop";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-QMUrA3OjxlDa1OxptJL7T3SPDTzSwVz6zz+ueh9eovM=";
> +    hash = "sha256-4jkVNfyEJ3CdCVe9z+bfj/63AU+HhNYgH4OEj1rl9Xo=";

It looks like upstream just re-tagged 1.5.2 :grimacing: https://github.com/inv2004/ttop/releases/tag/v1.5.2

It previously pointed at https://github.com/inv2004/ttop/commit/f0bc9c5663ca7aff679127d3340c77d0133ebe34 but was updated to https://github.com/inv2004/ttop/commit/214fcd123d03798c90b74f3b03b1556678fc7aab (comparison [here](https://github.com/inv2004/ttop/compare/f0bc9c5663ca7aff679127d3340c77d0133ebe34...214fcd123d03798c90b74f3b03b1556678fc7aab)).

I've updated the hash.
