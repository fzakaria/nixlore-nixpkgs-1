From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 20 Aug 2024 16:38:50 +0000
Message-ID: <324127.rc1723630004@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1723630004
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,299 @@
> [...]
> +        default = "immich";
> +        description = "The database user for immich.";
> +      };
> +      setupPgvectors = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = "Whether to add the pgvecto.rs extension (required to run immich) to postgresql.";
> +      };

Immich, according to the option description, requires this extension, so what use it is to make it conditional?
