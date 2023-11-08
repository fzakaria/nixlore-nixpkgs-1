From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Wed, 08 Nov 2023 18:19:29 +0000
Message-ID: <265481.rc1387032022@nixpkgs.nixlore.dev>
In-Reply-To: <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1387032022
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,18 @@ in
>          GZIP compression level of the resulting disk image (1-9).
>        '';
>      };
> +    virtualisation.googleComputeImage.efi =
> +      mkEnableOption (lib.mdDoc "Whether to use EFI booting");

This already adds a `Whether to enable...`:
https://github.com/nixos/nixpkgs/blob/master/lib/options.nix#L103-L103

So just putting something `EFI booting` is enough.
