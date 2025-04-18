From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 20:17:50 +0000
Message-ID: <399627.rc2051076883@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2050964092@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2050964092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051076883
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,84 @@
> [...]
> +    enable = lib.mkEnableOption "Enable lk-jwt-service";
> +    package = lib.mkPackageOption pkgs "lk-jwt-service" { };
> +
> +    livekit = {
> +      url = lib.mkOption {
> +        type = lib.types.str;
> +        description = ''
> +          The URL that livekit runs on, prefixed with `ws://` or `wss://` (recommended).

Fixed.
