From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 08:58:22 +0000
Message-ID: <356477.rc2062568856@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2062568856
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -42,6 +42,16 @@
> [...]
>  
> +      extraLocales = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        default = [ ];
> +        example = [ "nl_NL.UTF-8" ];
> +        description = ''
> +          Additional locales that the system should support, besides the one
> +          configured with {option}`i18n.defaultLocale`.

I would mention `extraLocaleSettings` here too, to be complete.
