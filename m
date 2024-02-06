From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Tue, 06 Feb 2024 21:46:06 +0000
Message-ID: <286176.rc1480576390@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477417957@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477417957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1480576390
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +      };
> +
> +  overlayOpts = { config, ... }: {
> +
> +    options.overlay = {
> +
> +      lowerdir = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.listOf lib.types.path);

What should I use instead of path? Just string?
