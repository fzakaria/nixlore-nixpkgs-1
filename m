From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 02:55:42 +0000
Message-ID: <279789.rc1482354303@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1481994944@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1481994944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482354303
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,165 @@
> [...]
> +                 <xres>x<yres>[M][R][-<bpp>][@<refresh>][i][m][eDd]
> +
> +              See for more information:
> +              - https://docs.kernel.org/fb/modedb.html
> +              - https://wiki.archlinux.org/title/Kernel_mode_setting#Forcing_modes
> +            '';
> +            example = lib.literalExpression ''
> +              "e"

I never used it outside "e" and don't actually know what else is it useful for. I'm pretty sure EDID always covered the use cases.
