From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 0.7.0 -> 6.0.0, add lts
Date: Fri, 05 Apr 2024 15:03:29 +0000
Message-ID: <301712.rc1553821959@nixpkgs.nixlore.dev>
In-Reply-To: <301712.rc1553760541@nixpkgs.nixlore.dev>
References: <301712@nixpkgs.nixlore.dev> <301712.rc1553760541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301712#discussion_r1553821959
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -109,7 +109,7 @@ in
>          {command}`incus` command line tool, among others.
>        '';
>  
> -      package = lib.mkPackageOption pkgs "incus" { };

This PR is also upgrading the non-lts to the same version as the lts, so I don't think it matters?
