From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: announce removal of `buildFlags` and `buildFlagsArray`
Date: Sat, 13 Apr 2024 11:26:16 +0000
Message-ID: <279391.rc1563966353@nixpkgs.nixlore.dev>
In-Reply-To: <279391.patch.b2f0e7301eaa@nixpkgs.nixlore.dev>
References: <279391@nixpkgs.nixlore.dev> <279391.patch.b2f0e7301eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279391#discussion_r1563966353
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxd-unwrapped-lts/package.nix b/pkgs/by-name/lx/lxd-unwrapped-lts/package.nix
> @@ -1,20 +1,20 @@
> [...]
> +, raft-canonical
> +, sqlite
> +, udev
> +, installShellFiles
> +, nixosTests
> +, gitUpdater
> +, callPackage
> +,

Please undo the formatting changes.
