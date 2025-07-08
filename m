From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Tue, 08 Jul 2025 13:38:44 +0000
Message-ID: <413422.rc2192565236@nixpkgs.nixlore.dev>
In-Reply-To: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2192565236
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -418,6 +418,16 @@ in
> [...]
>      };
> +    enabledApps = mkOption {
> +      type = types.nullOr (types.listOf types.str);
> +      default = null;
> +      example = [ ];
> +      description = ''
> +        If set will ensure only set apps are enabled, all other will be disabled.
> +        If `extraApps` is uded and `extraAppsEnable` is true, extraApps are automatically included.

```suggestion
        If `extraApps` is used and `extraAppsEnable` is true, extraApps are automatically included.
```
