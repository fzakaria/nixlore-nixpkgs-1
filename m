From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 19:31:26 +0000
Message-ID: <279789.rc1481982525@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1480315544@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1480315544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481982525
X-GitHub-Login: l0b0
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

> Those lines get rendered on search.nixos.org and I think for that they are bit long.

@SuperSandro2000 I'd rather have properly formatted content which overflows than improperly formatted content.

@nazarewk That said, is there a good reason to have empty space at the beginning of each modeline? We could align them further to the left.

As an aside, would tabs be appropriate to separate the pseudo-columns?
