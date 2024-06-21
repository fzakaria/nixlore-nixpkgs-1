From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-image: expose diskSize as a configurable option
Date: Fri, 21 Jun 2024 06:53:35 +0000
Message-ID: <321232.rc1648497389@nixpkgs.nixlore.dev>
In-Reply-To: <321232.rc1647738512@nixpkgs.nixlore.dev>
References: <321232@nixpkgs.nixlore.dev> <321232.rc1647738512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321232#discussion_r1648497389
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-options.nix b/nixos/modules/virtualisation/oci-options.nix
> @@ -9,6 +9,12 @@
>            Whether the OCI instance is using EFI.
>          '';
>        };
> +      diskSize = lib.mkOption {
> +        type = lib.types.int;
> +        default = 8192;
> +        description = "Size of the disk image created in MB.";
> +        example = "diskSize = 12288; # 12GiB";

Good suggestion. Respun, added you as co-author.
