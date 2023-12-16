From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sat, 16 Dec 2023 12:39:37 +0000
Message-ID: <272534.rc1428798868@nixpkgs.nixlore.dev>
In-Reply-To: <272534.rc1428787839@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.rc1428787839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1428798868
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +73,103 @@ in {
> [...]
> +            "11-channelmix-upmix" = {
> +              "stream.properties" = {
> +                "channelmix.upmix" = false;
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            Configuration for PipeWire. For details see

Improved the docs and converted the links to markdown
