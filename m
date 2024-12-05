From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:16:14 +0000
Message-ID: <353651.rc1871680992@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871615923@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871615923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871680992
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +          };
> +          global.unix_socket_path = lib.mkOption {
> +            type = lib.types.nullOr lib.types.path;
> +            default = null;
> +            description = ''
> +              Listen on a UNIX socket at the specified path. If listening on a UNIX socket,
> +              listening on an address will be disabled. The `address` option must be set to
> +              `null` (the default value). You must add your reverse proxy to the `conduwuit`

The suggestion is grammatically incorrect and makes it harder to read.
