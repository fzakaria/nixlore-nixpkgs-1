From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 06 Feb 2024 17:34:40 +0000
Message-ID: <279789.rc1480315023@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1480315023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,141 @@
> [...]
> +    hardware.display.edid.modelines = lib.mkOption {
> +      type = with lib.types; attrsOf str;
> +      default = { };
> +      description = lib.mdDoc ''
> +        Attribute set of XFree86 Modelines automatically converted
> +        and exposed as `edid/<name>.bin` files in initrd.
> +        See for more information:
> +        - `hardware.display.edid.packages`

Since this option is on the same level as this one, I don't think we need to mention it.
