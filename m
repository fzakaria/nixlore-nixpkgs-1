From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Tue, 07 Nov 2023 19:03:42 +0000
Message-ID: <265481.rc1385420143@nixpkgs.nixlore.dev>
In-Reply-To: <265481.rc1385416192@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.rc1385416192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1385420143
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,22 @@ in
>          GZIP compression level of the resulting disk image (1-9).
>        '';
>      };
> +
> +    virtualisation.googleComputeImage.efi = mkOption {
> +      type = types.bool;
> +      default = true;

Updated
