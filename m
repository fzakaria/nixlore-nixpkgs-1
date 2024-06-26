From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: remove deprecated functions and attributes
Date: Wed, 26 Jun 2024 23:45:58 +0000
Message-ID: <322755.rc1655644214@nixpkgs.nixlore.dev>
In-Reply-To: <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
References: <322755@nixpkgs.nixlore.dev> <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322755#discussion_r1655644214
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -2026,10 +2026,6 @@ rec {
>      in
>        (x // y) // mask;
>  
> -  # DEPRECATED
> -  zipWithNames = warn
> -    "lib.zipWithNames is a deprecated alias of lib.zipAttrsWithNames." zipAttrsWithNames;
> -

This just became a warning recently (https://github.com/NixOS/nixpkgs/pull/286117), I think it's too early to remove.
