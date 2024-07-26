From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Fri, 26 Jul 2024 21:58:01 +0000
Message-ID: <328669.rc1693638352@nixpkgs.nixlore.dev>
In-Reply-To: <328669.patch.5b67f3b831f3@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.patch.5b67f3b831f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693638352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
> @@ -0,0 +1,602 @@
> [...]
> +          To use this with a local database, set {option}`services.dependency-track.database.createLocally`
> +          to `false` and create the database and user.
> +        '';
> +      };
> +
> +      username = lib.mkOption {
> +        type = lib.types.str;
> +        default = "keycloak";

keycloak? Looks rather odd
