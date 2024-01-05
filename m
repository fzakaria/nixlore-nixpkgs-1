From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:10:16 +0000
Message-ID: <278454.rc1442699003@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442699003
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +      THEME_LIGHT_ERROR = lib.mkDefault "#EF5350";
> +      THEME_DARK_PRIMARY = lib.mkDefault "#E58325";
> +      THEME_DARK_ACCENT = lib.mkDefault "#007A99";
> +      THEME_DARK_SECONDARY = lib.mkDefault "#973542";
> +      THEME_DARK_SUCCESS = lib.mkDefault "#43A047";
> +      THEME_DARK_INFO = lib.mkDefault "#1976D2";
> +      THEME_DARK_WARNING = lib.mkDefault "#FF6D00";
> +      THEME_DARK_ERROR = lib.mkDefault "#EF5350";

That _way_ too many things, especially since they have default values in the app.

```suggestion
```
