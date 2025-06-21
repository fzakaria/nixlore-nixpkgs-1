From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-glib-translator: adress code review
Date: Sat, 21 Jun 2025 13:01:42 +0000
Message-ID: <418736.rc2160032617@nixpkgs.nixlore.dev>
In-Reply-To: <418736.patch.cdc7171be1b6@nixpkgs.nixlore.dev>
References: <418736@nixpkgs.nixlore.dev> <418736.patch.cdc7171be1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418736#discussion_r2160032617
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -30,19 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  buildInputs = [ gdk-pixbuf ];
> +  propagatedBuildInputs = [ glib ];
>  
>    meta = {
> -    description = "GTK module that strips menus from all GTK programs, converts to MenuModel and sends to AppMenu";
> -    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/tree/${finalAttrs.version}/subprojects/appmenu-gtk-module";
> +    description = "Library for translating from DBusMenu to GMenuModel";
> +    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/tree/${finalAttrs.version}/subprojects/appmenu-glib-translator";

Initially, I confused `appmenu-gtk-module` with `appmenu-glib-translator` and forgot to change the description, thanks for spotting this!
