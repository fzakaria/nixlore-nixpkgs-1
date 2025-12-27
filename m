From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: add ST-Link udev rules
Date: Sat, 27 Dec 2025 18:17:56 +0000
Message-ID: <371538.rc2649262175@nixpkgs.nixlore.dev>
In-Reply-To: <371538.patch.3ea83e79c77e@nixpkgs.nixlore.dev>
References: <371538@nixpkgs.nixlore.dev> <371538.patch.3ea83e79c77e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371538#discussion_r2649262175
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/stlink.nix b/nixos/modules/hardware/stlink.nix
> @@ -0,0 +1,71 @@
> [...]
> +      default = "root";
> +      example = "nobody";
> +      description = "Owner of ST-Link devices";
> +    };
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      default = "plugdev";
> +      example = "nobody";

not a blocker, but we generally discourage using the nobody user/group; a different example would be nice.
