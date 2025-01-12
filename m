From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/echoip: init module
Date: Sun, 12 Jan 2025 16:34:17 +0000
Message-ID: <372970.rc1912488314@nixpkgs.nixlore.dev>
In-Reply-To: <372970.patch.6a6d7de92163@nixpkgs.nixlore.dev>
References: <372970@nixpkgs.nixlore.dev> <372970.patch.6a6d7de92163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372970#discussion_r1912488314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/echoip.nix b/nixos/modules/services/web-apps/echoip.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +    enableReverseHostnameLookups = lib.mkEnableOption "reverse hostname lookups";
> +
> +    remoteIpHeader = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      description = "Header to trust for remote IP, if present";
> +      default = null;
> +      example = "X-Real-IP";

We should also add an option to configure nginx and set this value correct.
