From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Tue, 02 Jan 2024 02:20:41 +0000
Message-ID: <277935.rc1439122217@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1439122217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +            Gtk3
> +            LocaleGettext
> +            libintl-perl
> +          ]
> +        )
> +      } \
> +      --set GI_TYPELIB_PATH ${
> +        lib.concatStringsSep ":" [

Please use GI_TYPELIB_PATH as demonstrated here https://github.com/NixOS/nixpkgs/blob/63143ac2c9186be6d9da6035fa22620018c85932/doc/languages-frameworks/gnome.section.md#onto-wrapgappshook-ssec-gnome-hooks
