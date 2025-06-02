From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 21:43:33 +0000
Message-ID: <413357.rc2122216630@nixpkgs.nixlore.dev>
In-Reply-To: <413357.rc2122211489@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.rc2122211489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2122216630
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    cairo
> +    dbus
> +    gdk-pixbuf
> +    glib
> +    gtk4

Once they're inside `nativeBuildInputs` you don't need to also specify them in `buildInputs` - just once is fine ;p
