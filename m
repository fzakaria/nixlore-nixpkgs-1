From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 7.0.3 -> 7.1
Date: Fri, 03 Nov 2023 15:26:22 +0000
Message-ID: <262276.rc1381878213@nixpkgs.nixlore.dev>
In-Reply-To: <262276.rc1367546038@nixpkgs.nixlore.dev>
References: <262276@nixpkgs.nixlore.dev> <262276.rc1367546038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262276#discussion_r1381878213
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20289,8 +20289,9 @@ with pkgs;
>    texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
>    texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
>    texinfo6 = callPackage ../development/tools/misc/texinfo/6.8.nix { };
> -  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
> -  texinfo = texinfo7;
> +  texinfo7_0 = callPackage ../development/tools/misc/texinfo/7.0.nix { };

@SuperSandro2000 What are your thoughts around removing `texinfo7_0` in favor of `texinfo7_1` and using the [patch below](https://github.com/NixOS/nixpkgs/pull/262276#issuecomment-1784209023)?
