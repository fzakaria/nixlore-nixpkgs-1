From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 19:39:15 +0000
Message-ID: <279789.rc1481993356@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481993356
X-GitHub-Login: l0b0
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

As an end user, my first question when looking at this would be when to use it. Basically, how can I tell whether my system already has the relevant EDID file *somewhere*? I'm not certain whether this is the right place to put this documentation verbatim, but a link to a good reference would also work.
