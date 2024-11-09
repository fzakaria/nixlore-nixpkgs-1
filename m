From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mirakuru,pgsanity}: fix builds
Date: Sat, 09 Nov 2024 22:23:37 +0000
Message-ID: <354774.rc1835537155@nixpkgs.nixlore.dev>
In-Reply-To: <354774.rc1835521771@nixpkgs.nixlore.dev>
References: <354774@nixpkgs.nixlore.dev> <354774.rc1835521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354774#discussion_r1835537155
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

Fair enough, I won't block it then.
