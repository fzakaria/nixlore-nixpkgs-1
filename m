From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Sun, 21 Jul 2024 19:44:45 +0000
Message-ID: <304918.rc1685801375@nixpkgs.nixlore.dev>
In-Reply-To: <304918.r2190389420@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.r2190389420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1685801375
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -529,6 +529,8 @@ with pkgs;
>  
>    coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
>  
> +  cope = callPackage ../tools/misc/cope { };
> +

```suggestion
```

See overall comment
