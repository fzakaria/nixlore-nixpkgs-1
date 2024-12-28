From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sat, 28 Dec 2024 21:10:40 +0000
Message-ID: <368909.rc1899000514@nixpkgs.nixlore.dev>
In-Reply-To: <368909.rc1898985284@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev> <368909.rc1898985284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#discussion_r1899000514
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch b/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch
> @@ -0,0 +1,26 @@
> +From 9d66aa1f2797f70701bd601c4565043bc4333ebb Mon Sep 17 00:00:00 2001

To avoid adding irrelevant information to the nixpkgs repo.  What benefit is there of keeping?

```
configure | 2 +-
1 file changed, 1 insertion(+), 1 deletion(-)
``` 

There are a lot of projects referred to by the nix monorepo, each with vast quantities of irrelevant information about them that could be included, but isn't to avoid pointless bloat, slower evals, slower clones, etc.

This is of course a minor example of that, but I still see so no reason halve the size of this file, so I think it should be done
