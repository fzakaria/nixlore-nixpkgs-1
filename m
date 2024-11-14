From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/g810-led: init
Date: Thu, 14 Nov 2024 12:51:41 +0000
Message-ID: <355884.rc1842170706@nixpkgs.nixlore.dev>
In-Reply-To: <355884.rc1842166749@nixpkgs.nixlore.dev>
References: <355884@nixpkgs.nixlore.dev> <355884.rc1842166749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355884#discussion_r1842170706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/g810-led.nix b/nixos/modules/services/hardware/g810-led.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.g810-led;
> +in
> +

Removed it.
