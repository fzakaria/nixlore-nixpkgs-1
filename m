From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: init bat module
Date: Tue, 12 Nov 2024 18:15:59 +0000
Message-ID: <350079.rc1838566549@nixpkgs.nixlore.dev>
In-Reply-To: <350079.patch.3a068accfd4b@nixpkgs.nixlore.dev>
References: <350079@nixpkgs.nixlore.dev> <350079.patch.3a068accfd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350079#discussion_r1838566549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  inherit (lib.options) mkEnableOption mkPackageOption mkOption;
> +  inherit (lib.modules) mkIf;
> +  inherit (lib.lists) optionals;
> +  inherit (lib.types) lines;

Please take everything from lib directly
