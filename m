From: "DerrikMilligan" <DerrikMilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 18:05:08 +0000
Message-ID: <409140.rc2105187549@nixpkgs.nixlore.dev>
In-Reply-To: <409140.rc2104949810@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.rc2104949810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2105187549
X-GitHub-Login: DerrikMilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rdt-client.nix b/nixos/modules/services/torrent/rdt-client.nix
> @@ -0,0 +1,134 @@
> [...]
> +        description = "Directory containing the database.";
> +      };
> +
> +      logDir = mkOption {
> +        type = path;
> +        default = "${cfg.dataDir}/log";
> +        defaultText = "\${cfg.dataDir}/log";
> +        description = "Directory where the logs will be stored";

Fixed.
