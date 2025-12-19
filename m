From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 19 Dec 2025 00:05:05 +0000
Message-ID: <423867.rc2633083230@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633083230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,693 @@
> [...]
> +          default = config.services.redis.servers.dawarich.unixSocket;
> +          defaultText = lib.literalExpression "config.services.redis.servers.dawarich.unixSocket";
> +        };
> +
> +        port = lib.mkOption {
> +          description = "The port of the redis server Dawarich will connect to.";
> +          type = lib.types.port;
> +          default = 0;

What means port 0?
