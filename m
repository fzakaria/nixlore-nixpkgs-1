From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Wed, 26 Jun 2024 14:24:11 +0000
Message-ID: <320060.rc1654975662@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1654975662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -0,0 +1,93 @@
> [...]
> +        HBOX_STORAGE_DATA = "/var/lib/homebox/data";
> +        HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
> +        HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
> +        HBOX_MODE = "production";
> +      '';
> +      description = ''
> +        The homebox configuration as Environment variables. For definitions and available options see the upstream documentation at:
> +        [docs](https://hay-kot.github.io/homebox/quick-start/#env-variables-configuration).

```suggestion
        The homebox configuration as Environment variables. For definitions and available options see the upstream [documentation](https://hay-kot.github.io/homebox/quick-start/#env-variables-configuration) at.
```
