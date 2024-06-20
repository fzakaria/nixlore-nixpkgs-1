From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-image: expose diskSize as a configurable option
Date: Thu, 20 Jun 2024 13:16:22 +0000
Message-ID: <321232.rc1647561922@nixpkgs.nixlore.dev>
In-Reply-To: <321232.patch.80712f254c21@nixpkgs.nixlore.dev>
References: <321232@nixpkgs.nixlore.dev> <321232.patch.80712f254c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321232#discussion_r1647561922
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-options.nix b/nixos/modules/virtualisation/oci-options.nix
> @@ -9,6 +9,13 @@
>            Whether the OCI instance is using EFI.
>          '';
>        };
> +      diskSize = lib.mkOption {
> +        type = lib.types.int;
> +        default = 8192;
> +        description = ''
> +          Size of the disk image created.

Would be good to mention the unit used. And an example that a human can properly understand.
