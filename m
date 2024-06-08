From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Sat, 08 Jun 2024 15:39:19 +0000
Message-ID: <304918.rc1632062572@nixpkgs.nixlore.dev>
In-Reply-To: <304918.patch.8019b9413dea@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.patch.8019b9413dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1632062572
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -179,7 +179,7 @@ mapAliases ({
>    clpm = throw "'clpm' has been removed from nixpkgs"; # Added 2024-04-01
>    collada-dom = opencollada; # added 2024-02-21
>    composable_kernel = throw "'composable_kernel' has been replaced with 'rocmPackages.composable_kernel'"; # Added 2023-10-08
> -  cope = throw "'cope' has been removed, as it is broken in nixpkgs since it was added, and fixing it is not trivial"; # Added 2024-04-12
> +  cope = callPackage ../tools/misc/cope { };

```suggestion
```

packages should go in `pkgs/by-name` (preferred) or be added to `pkgs/top-level/all-packages.nix`
