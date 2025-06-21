From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add native dialog
Date: Sat, 21 Jun 2025 18:37:54 +0000
Message-ID: <416597.rc2160114465@nixpkgs.nixlore.dev>
In-Reply-To: <416597.patch.7ca64ba3dd68@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev> <416597.patch.7ca64ba3dd68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597#discussion_r2160114465
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -200,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
>                libjpeg
>                libwebp
>                optipng
> +              zenity

`calibre` supports both zenity and kdialog and chooses whichever is available and based on environment. I don't think zenity should be preferred by the derivation, just let the app logic check user's PATH.
```suggestion
```
