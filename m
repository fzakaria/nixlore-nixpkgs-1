From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 14:17:26 +0000
Message-ID: <347605.rc1795536419@nixpkgs.nixlore.dev>
In-Reply-To: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1795536419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
> @@ -35,10 +62,15 @@ $ flatpak update
> [...]
>  ```ShellSession
>  $ flatpak search bustle
>  $ flatpak install flathub org.freedesktop.Bustle
>  $ flatpak run org.freedesktop.Bustle
>  ```
> -Again, GNOME Software offers graphical interface for these tasks.
> +
> +GNOME Software offers a graphical interface for these tasks.

KDE has Discover for that
