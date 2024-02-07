From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 19:33:13 +0000
Message-ID: <279789.rc1481985172@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481985172
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,165 @@
> [...]
> +          };
> +          mode = lib.mkOption {
> +            type = with lib.types; nullOr str;
> +            default = null;
> +            description = lib.mdDoc ''
> +              An `video` kernel parameter (framebuffer mode) configuration for the specific output:
> +
> +                 <xres>x<yres>[M][R][-<bpp>][@<refresh>][i][m][eDd]

[Code blocks should be indented by 4 spaces](https://daringfireball.net/projects/markdown/syntax#precode) relative to the surrounding text.
