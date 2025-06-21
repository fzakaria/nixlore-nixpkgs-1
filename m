From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.2.1 -> 4.3.2
Date: Sat, 21 Jun 2025 18:23:47 +0000
Message-ID: <414395.rc2160110226@nixpkgs.nixlore.dev>
In-Reply-To: <414395.patch.2055acbbb73f@nixpkgs.nixlore.dev>
References: <414395@nixpkgs.nixlore.dev> <414395.patch.2055acbbb73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414395#discussion_r2160110226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiphos/package.nix b/pkgs/by-name/xi/xiphos/package.nix
> @@ -73,16 +60,13 @@ stdenv.mkDerivation rec {
> [...]
>      dbus-glib
> -    enchant2
>      glib
> -    gtk3
> -    gtkhtml
>      icu
> -    isocodes
> +    gtkhtml

Can you keep it sorted please?
