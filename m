From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 22:02:52 +0000
Message-ID: <399627.rc2051171148@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2051155855@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2051155855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051171148
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,135 @@
> [...]
> +    package = lib.mkPackageOption pkgs "livekit" { };
> +
> +    keyFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        LiveKit key file, with syntax `APIkey: secret`.
> +        The key and secret are used by other clients or services to connect to your Livekit instance.
> +      '';

FWIW this is the same syntax that https://github.com/element-hq/lk-jwt-service#configuration talks about. I think it's okay.
