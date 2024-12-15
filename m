From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Sun, 15 Dec 2024 20:21:52 +0000
Message-ID: <357523.rc1885842624@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1885718787@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1885718787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1885842624
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,143 @@
> [...]
> +                "xfs"
> +                "btrfs"
> +              ];
> +              default = "ext4";
> +              description = "Filesystem type (supported: ext4, xfs, btrfs)";
> +            };
> +
> +            mountPoint = lib.mkOption {

The goal was to not use disko that why have create this module.
