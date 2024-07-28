From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Sun, 28 Jul 2024 20:32:51 +0000
Message-ID: <330688.rc1694319786@nixpkgs.nixlore.dev>
In-Reply-To: <330688.r2203569295@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.r2203569295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1694319786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,65 @@
> [...]
> +    hash = "sha256-u1kFw8JksWvMtAn1SqdcZeDs8kv5s0mdAj2+leXzMcc=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/peplin/pygatt/commit/da92182ee1355708344ace0a1dd9c7ed38cb49f1.patch?full_index=1";
> +      hash = "sha256-CiVwobvlJPUw/N5atVGf7ky7OzTIPN7CoFcWTJP5MwI=";
> +    })

A link to the PR would be great again.
