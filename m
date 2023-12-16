From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sat, 16 Dec 2023 14:26:51 +0000
Message-ID: <272534.rc1428823656@nixpkgs.nixlore.dev>
In-Reply-To: <272534.rc1428823468@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.rc1428823468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1428823656
X-GitHub-Login: K900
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

Also, weird capitalization all over. Also, I was thinking about something more like "every attrset becomes a separate drop-in file in /etc/pipewire/pipewire.conf.d".
