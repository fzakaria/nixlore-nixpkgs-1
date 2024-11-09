From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mirakuru,pgsanity}: fix builds
Date: Sat, 09 Nov 2024 20:46:49 +0000
Message-ID: <354774.rc1835521771@nixpkgs.nixlore.dev>
In-Reply-To: <354774.patch.e07f6a75653d@nixpkgs.nixlore.dev>
References: <354774@nixpkgs.nixlore.dev> <354774.patch.e07f6a75653d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354774#discussion_r1835521771
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
> @@ -13,18 +14,23 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-I1TKP0ESuBMTcReZf0tryjvGpSpwzofwmOiQqhyr6Zg=";
> +    hash = "sha256-blk4Oclb3+Cj3RH7BhzacfoPFDBIP/zgv4Ct7fawGnQ=";
>    };
>  
> +  patches = [
> +    # https://github.com/ClearcodeHQ/mirakuru/pull/810
> +    ./tmpdir.patch

How about using this URL instead? https://github.com/ClearcodeHQ/mirakuru/commit/68526a308fb6cbecba6896ea5ee295821174f9a5.patch
