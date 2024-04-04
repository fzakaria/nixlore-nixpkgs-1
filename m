From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2021.8.0 -> 2021.11.0
Date: Thu, 04 Apr 2024 16:48:29 +0000
Message-ID: <301391.rc1552066867@nixpkgs.nixlore.dev>
In-Reply-To: <301391.rc1551783386@nixpkgs.nixlore.dev>
References: <301391@nixpkgs.nixlore.dev> <301391.rc1551783386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301391#discussion_r1552066867
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17093,7 +17093,8 @@ with pkgs;
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
>    tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
> -  tbb_2021_8 = callPackage ../development/libraries/tbb { };
> +  tbb_2021_8 = callPackage ../development/libraries/tbb/2021_8.nix { };
> +  tbb_2021_11 = callPackage ../development/libraries/tbb { };

Oh, in that case, a treewide naming from `tbb_2021_8` to `tbb_2021_11` might also be a solution.
