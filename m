From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 09:12:01 +0000
Message-ID: <279789.rc1481142866@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1480315544@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1480315544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481142866
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,141 @@
> [...]
> +        and exposed as `edid/<name>.bin` files in initrd.
> +        See for more information:
> +        - `hardware.display.edid.packages`
> +        - https://en.wikipedia.org/wiki/XFree86_Modeline
> +      '';
> +      example = lib.literalExpression ''
> +        {
> +          "PG278Q_60" = "    241.50   2560 2608 2640 2720   1440 1443 1448 1481   -hsync +vsync";

but to be honest this defeats the whole purpose of being visually similar to Modelines
