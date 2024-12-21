From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Sat, 21 Dec 2024 11:51:55 +0000
Message-ID: <357523.rc1894610811@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1885718787@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1885718787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1894610811
X-GitHub-Login: SigmaSquadron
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

Disko is the ideal place for something like this, especially since Disko is also written in `bash`.
