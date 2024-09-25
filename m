From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Wed, 25 Sep 2024 21:53:38 +0000
Message-ID: <344305.rc1776035130@nixpkgs.nixlore.dev>
In-Reply-To: <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev> <344305.patch.c78e67859b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#discussion_r1776035130
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -1,9 +1,10 @@
> [...]
>  
>  {
>    sm64ex = callPackage ./sm64ex.nix { };
>  
>    sm64ex-coop = callPackage ./coop.nix { };
> -}.${branch}
> +
> +  sm64baserom = callPackage ./baserom.nix { };

```suggestion
```
