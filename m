From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appmenu-glib-translator: init at 25.04
Date: Fri, 20 Jun 2025 19:21:55 +0000
Message-ID: <418435.rc2159551790@nixpkgs.nixlore.dev>
In-Reply-To: <418435.rc2159223937@nixpkgs.nixlore.dev>
References: <418435@nixpkgs.nixlore.dev> <418435.rc2159223937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418435#discussion_r2159551790
X-GitHub-Login: PerchunPak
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
> +    description = "GTK Module than strips menus from all GTK programs, converts to MenuModel and sends to AppMenu";

Good catch!
