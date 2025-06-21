From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appmenu-glib-translator: init at 25.04
Date: Sat, 21 Jun 2025 08:32:23 +0000
Message-ID: <418435.rc2159978108@nixpkgs.nixlore.dev>
In-Reply-To: <418435.patch.933ee4c35bb4@nixpkgs.nixlore.dev>
References: <418435@nixpkgs.nixlore.dev> <418435.patch.933ee4c35bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418435#discussion_r2159978108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gobject-introspection
> +    gtk3
> +  ];
> +
> +  meta = {
> +    description = "GTK module that strips menus from all GTK programs, converts to MenuModel and sends to AppMenu";

This is also talking about `appmenu-gtk-module`, there is no GTK module here. Maybe something like:


> Library for translating from DBusMenu to GMenuModel
