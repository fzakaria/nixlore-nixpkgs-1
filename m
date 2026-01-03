From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: add settings
Date: Sat, 03 Jan 2026 02:24:36 +0000
Message-ID: <380361.rc2658655418@nixpkgs.nixlore.dev>
In-Reply-To: <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
References: <380361@nixpkgs.nixlore.dev> <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380361#discussion_r2658655418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
> @@ -7,23 +7,84 @@
> [...]
> +
>      package = mkPackageOption pkgs "speechd" { };
> +
> +    config = mkOption {
> +      type = with lib.types; nullOr lines;
> +      default = null;
> +      description = ''
> +        System wide configuration file for Speech Dispatcher. This will be used if user configuration file is not found.

```suggestion
        System wide configuration file for Speech Dispatcher. This will be used if no user configuration file is found.
```
