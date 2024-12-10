From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Tue, 10 Dec 2024 11:29:04 +0000
Message-ID: <337345.rc1877924600@nixpkgs.nixlore.dev>
In-Reply-To: <337345.patch.b0ee1095295d@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev> <337345.patch.b0ee1095295d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#discussion_r1877924600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -1,38 +1,439 @@
> [...]
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            description = ''
> +              Name of the control, as it appears in `alsamixer`.
> +              If null it will be the same as the softvol device name.
> +            '';
> +          };
> +          options.device = lib.mkOption {

We don't need to repeat options here
