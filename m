From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgbackrest: init
Date: Tue, 06 May 2025 12:46:00 +0000
Message-ID: <404384.rc2075397432@nixpkgs.nixlore.dev>
In-Reply-To: <404384.patch.9d78475ae9a9@nixpkgs.nixlore.dev>
References: <404384@nixpkgs.nixlore.dev> <404384.patch.9d78475ae9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404384#discussion_r2075397432
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
> @@ -0,0 +1,372 @@
> [...]
> +    maintainers = with lib.maintainers; [ wolfgangwalther ];
> +  };
> +
> +  # TODO: Add enableServer option and corresponding pgBackRest TLS server service.
> +  # TODO: Allow command-specific options
> +  # TODO: Write wrapper around pgbackrest to turn --repo=<name> into --repo=<number>
> +  # TODO: Add support for more repository types
> +  # TODO: Support passing encryption key safely

The encryption key is blocked on https://github.com/pgbackrest/pgbackrest/issues/2621, probably the same as the s3 options.
