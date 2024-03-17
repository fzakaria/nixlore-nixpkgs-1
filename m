From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 22:28:18 +0000
Message-ID: <290979.rc1527628571@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1527625248@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1527625248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527628571
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -29,12 +29,30 @@ in
> [...]
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +            Enable dynamic CDI configuration for NVidia devices by running nvidia-container-toolkit on boot.
> +          '';
> +        };
> +
> +        mount-nvidia-binaries = mkOption {

+1, yeah, `tools` might be a more accurate name.
