From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Mon, 01 Apr 2024 14:56:27 +0000
Message-ID: <295452.rc1546414871@nixpkgs.nixlore.dev>
In-Reply-To: <295452.rc1545710084@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.rc1545710084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1546414871
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -0,0 +1,37 @@
> [...]
> +      extraPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [];
> +        description = lib.mdDoc ''
> +          List of packages to provide to appimage-run.
> +        '';
> +      };
> +      binfmt = lib.mkEnableOption (lib.mdDoc "binfmt to directly execute AppImage's");

didn't realise lib.mdDoc was not necessary
