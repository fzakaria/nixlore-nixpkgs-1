From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sun, 17 Dec 2023 10:17:13 +0000
Message-ID: <272534.rc1429114384@nixpkgs.nixlore.dev>
In-Reply-To: <272534.rc1428823468@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.rc1428823468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1429114384
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +73,120 @@ in {
> [...]
> +            "11-channelmix-upmix" = {
> +              "stream.properties" = {
> +                "channelmix.upmix" = false;
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            The pipwwire config can be used to configure the PipeWire server, including adding Virtual Devices and filter chains.

The PipeWire website and git repo use  `PipeWire` so i changed all of them to that
