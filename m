From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traccar: Rework configuration file creation.
Date: Tue, 03 Jun 2025 21:04:23 +0000
Message-ID: <413653.rc2124928295@nixpkgs.nixlore.dev>
In-Reply-To: <413653.patch.51462b8a68c0@nixpkgs.nixlore.dev>
References: <413653@nixpkgs.nixlore.dev> <413653.patch.51462b8a68c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413653#discussion_r2124928295
X-GitHub-Login: FliegendeWurst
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

```suggestion
        and then specify `TRACCAR_DB_PASSWORD="<secret>"` in the environment file.
```
LGTM otherwise.
