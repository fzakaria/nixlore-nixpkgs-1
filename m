From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 18:56:55 +0000
Message-ID: <361571.rc2121933452@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2120730434@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2120730434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2121933452
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,106 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with { inherit (lib) mkOption types; };
> +

Is a `with` for lib things generally frowned upon? Or do you think it's unnecessary in this case specifically?
