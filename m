From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 09:06:59 +0000
Message-ID: <279789.rc1481136212@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1480317938@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1480317938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481136212
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,141 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  # services.udev implements hardware.firmware option,
> +  # there is no point running EDIDs without it
> +  config = lib.mkIf config.services.udev.enable {

what do you think about the new version?
