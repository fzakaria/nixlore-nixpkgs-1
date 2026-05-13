From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:56:15 +0000
Message-ID: <409878.rc3237399270@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.36114916a325@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.36114916a325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237399270
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
> @@ -0,0 +1,523 @@
> [...]
> +        {
> +          DJANGO_ALLOWED_HOSTS = "*";
> +        }
> +      '';
> +      description = ''
> +        Configuration options of drive.
> +
> +        See https://github.com/suitenumerique/drive/blob/v${cfg.package.version}/docs/env.md

```suggestion
        See <https://github.com/suitenumerique/drive/blob/v${cfg.package.version}/docs/env.md>
```
