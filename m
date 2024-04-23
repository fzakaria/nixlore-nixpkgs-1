From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environment option
Date: Tue, 23 Apr 2024 09:59:14 +0000
Message-ID: <306143.rc1575989500@nixpkgs.nixlore.dev>
In-Reply-To: <306143.patch.07bd1dc94e06@nixpkgs.nixlore.dev>
References: <306143@nixpkgs.nixlore.dev> <306143.patch.07bd1dc94e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306143#discussion_r1575989500
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -137,6 +137,15 @@ in {
>          will be substituted into the static configuration file using envsubst.
>        '';
>      };
> +
> +    environment = mkOption {

a user could just set `systemd.services.traefik.environment` directly, the option doesn't bring much to the table IMO
