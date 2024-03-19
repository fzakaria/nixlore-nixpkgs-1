From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 19:21:45 +0000
Message-ID: <290495.rc1530959660@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530805218@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530805218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530959660
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +                type = bool;
> +                default = false;
> +                description = "If set to true, no write actions will be allowed on the SFTP server.";
> +              };
> +            };
> +          };
> +          docker = {
> +            network = {

Not sure how to handle this with services that don't use the nixos options to manage their networks (like this one), and even then which nixos options would show the locally assigned options.
