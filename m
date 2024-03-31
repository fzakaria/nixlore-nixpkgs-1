From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Sun, 31 Mar 2024 18:43:58 +0000
Message-ID: <290495.rc1545771356@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530803367@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530803367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1545771356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +            root_directory = mkOption {
> +              type = path;
> +              default = "/var/lib/pterodactyl";
> +              description = "Root directory where daemon data is stored.";
> +            };
> +            log_directory = mkOption {
> +              type = path;
> +              default = "/var/log/pterodactyl";

Can we redirect the file logging to /dev/log which ends up in journald?
