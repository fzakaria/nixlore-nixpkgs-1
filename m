From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 18:12:52 +0000
Message-ID: <286176.rc1477416087@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477416087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +      lowerdir = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.listOf lib.types.path);
> +        default = null;
> +        description = lib.mdDoc ''
> +          The list of path(s) to the lowerdir(s).
> +
> +          To create a writable overlay, you MUST provide and upperdir and a

Sorry for the nitpick, but this is supposed to be "you MUST provide _an_ upperdir [...]" here, correct?
