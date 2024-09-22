From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add upgrade guide for bumping nix versions
Date: Sun, 22 Sep 2024 15:54:51 +0000
Message-ID: <343731.rc1770583707@nixpkgs.nixlore.dev>
In-Reply-To: <343731.patch.e36ab64536f2@nixpkgs.nixlore.dev>
References: <343731@nixpkgs.nixlore.dev> <343731.patch.e36ab64536f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343731#discussion_r1770583707
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
> @@ -0,0 +1,34 @@
> [...]
> +```
> +# Replace $version with the actual Nix version
> +curl https://releases.nixos.org/nix/nix-$version/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix
> +```
> +
> +## Major Version Bumps
> +
> +If you're updating `nixVersions.stable`, follow all the steps mentioned above, but use the **staging-next** branch for your pull request.

Probably best to target `staging` in general.

In the case of the current 2.24 bump it was merged into the current staging-next cycle that was at the beginning/just starting.

but in general someone could attempt to merge in into a staging-next cycle that is about to get merged or during no staging-next cycle.
