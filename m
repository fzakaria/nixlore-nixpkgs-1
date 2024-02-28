From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: init
Date: Wed, 28 Feb 2024 16:36:47 +0000
Message-ID: <283229.rc1506258670@nixpkgs.nixlore.dev>
In-Reply-To: <283229.rc1506185260@nixpkgs.nixlore.dev>
References: <283229@nixpkgs.nixlore.dev> <283229.rc1506185260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283229#discussion_r1506258670
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -1,7 +1,7 @@
>  /*
> -  To run:
> +  Run with:
>  
> -      nix-shell maintainers/scripts/update.nix
> +      maintainers/scripts/update

This line takes care of that

> ```
> cd "$(dirname "${BASH_SOURCE[0]}")/../.."
> ```

https://github.com/NixOS/nixpkgs/pull/283229/files#diff-6f027de646163b2d7d401a1d09c112d4fd73660577c466c1ab3c8dcf0574e79dR2
