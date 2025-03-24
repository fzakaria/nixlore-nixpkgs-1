From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: add experimental support for bcachefs
Date: Mon, 24 Mar 2025 07:42:39 +0000
Message-ID: <391885.rc2009632958@nixpkgs.nixlore.dev>
In-Reply-To: <391885.rc2008052232@nixpkgs.nixlore.dev>
References: <391885@nixpkgs.nixlore.dev> <391885.rc2008052232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391885#discussion_r2009632958
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -55,10 +55,15 @@ let
> [...]
> +        "btrfs"
> +        "bcachefs"
> +      ];
>        default = "btrfs";
>        description = ''
>          Filesystem type. Only btrfs is stable and tested.
> +
> +        bcachefs is only experimental

Ok, update my commit, and rebase on master.
