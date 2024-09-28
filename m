From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sat, 28 Sep 2024 20:27:31 +0000
Message-ID: <345057.rc1779750437@nixpkgs.nixlore.dev>
In-Reply-To: <345057.rc1779451516@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.rc1779451516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1779750437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -13,6 +13,14 @@
>          [XDG Icon Theme specification](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html).
>        '';
>      };
> +    xdg.icons.fallbackThemes = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [];
> +      description = ''
> +        Names of the fallback icon/cursor themes, in order of preference, to be used when no other icon can be found.

Looks like you are right https://web.archive.org/web/20021017204142/http://www.freedesktop.org/standards/icon-theme-spec/icon-theme-spec.html#directory_layout
