From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sat, 28 Sep 2024 09:24:48 +0000
Message-ID: <345057.rc1779451782@nixpkgs.nixlore.dev>
In-Reply-To: <345057.patch.ce7068660a63@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.patch.ce7068660a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1779451782
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -13,6 +13,14 @@
>          [XDG Icon Theme specification](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html).
>        '';
>      };
> +    xdg.icons.fallbackThemes = lib.mkOption {

Maybe this to avoid confusion?
```suggestion
    xdg.icons.fallbackCursorThemes = lib.mkOption {
```
