From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sun, 17 Dec 2023 10:18:14 +0000
Message-ID: <272534.rc1429114610@nixpkgs.nixlore.dev>
In-Reply-To: <272534.rc1428823539@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.rc1428823539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1429114610
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +73,120 @@ in {
> [...]
> +                "channelmix.upmix" = false;
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            The pipwwire config can be used to configure the PipeWire server, including adding Virtual Devices and filter chains.
> +
> +            The number in front of the file denotes the order in which they are being loaded. Lists in first level attrs will be merged, and everything else will be overridden by later-loaded config files.

Changed it should be better now
