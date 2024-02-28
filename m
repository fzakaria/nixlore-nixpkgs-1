From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: init
Date: Wed, 28 Feb 2024 15:50:55 +0000
Message-ID: <283229.rc1506185260@nixpkgs.nixlore.dev>
In-Reply-To: <283229.patch.2233825b9da5@nixpkgs.nixlore.dev>
References: <283229@nixpkgs.nixlore.dev> <283229.patch.2233825b9da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283229#discussion_r1506185260
X-GitHub-Login: AndersonTorres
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

Shouldn't this be written as

```suggestion
      ./scripts/update
```

or something like that? The `.` (or the `$(pwd)/update` full  path) is sometimes required when running scripts.
