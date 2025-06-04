From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traccar: Rework configuration file creation.
Date: Wed, 04 Jun 2025 16:58:03 +0000
Message-ID: <413653.rc2127052364@nixpkgs.nixlore.dev>
In-Reply-To: <413653.rc2124928295@nixpkgs.nixlore.dev>
References: <413653@nixpkgs.nixlore.dev> <413653.rc2124928295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413653#discussion_r2127052364
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -56,16 +74,16 @@ in
> 
>          Can be used for storing the secrets without making them available in the world-readable Nix store.
> 
> -        For example, you can set {option}`services.traccar.settings.databasePassword = "$TRACCAR_DB_PASSWORD"`
> -        and then specify `TRACCAR_DB_PASSWORD="<secret>"` in the environment file.
> +        For example, you can set {option}`services.traccar.settings.database.password = "$TRACCAR_DB_PASSWORD"`
> +        and then specify `TRACCAR_DB_PASSWORD="<secret>"` in the environent file.

Done, thanks for your review!
