From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 03:36:40 +0000
Message-ID: <279789.rc1482374364@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1481993356@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1481993356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482374364
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,165 @@
> [...]
> +        };
> +    };
> +
> +    hardware.display.edid.linuxhw = lib.mkOption {
> +      type = with lib.types; attrsOf (listOf str);
> +      default = { };
> +      description = lib.mdDoc ''
> +        Exposes EDID files from https://github.com/linuxhw/EDID

I'm pretty sure the link contains enough background information, but I can add some practical information to the docs.
