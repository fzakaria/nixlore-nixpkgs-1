From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add progressFps option
Date: Thu, 30 Jan 2025 17:34:10 +0000
Message-ID: <378041.rc1936010024@nixpkgs.nixlore.dev>
In-Reply-To: <378041.patch.aca35b7fd69e@nixpkgs.nixlore.dev>
References: <378041@nixpkgs.nixlore.dev> <378041.patch.aca35b7fd69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378041#discussion_r1936010024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -292,6 +292,15 @@ in
> [...]
>                '';
>              };
> +
> +            progressFps = lib.mkOption {
> +              type = with lib.types; nullOr numbers.nonnegative;
> +              default = null;
> +              description = ''
> +                Controls the frequency of progress reporting. (Works in non-interactive consoles)

```suggestion
                Controls the frequency of progress reporting.
```
