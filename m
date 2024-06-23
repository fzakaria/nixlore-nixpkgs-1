From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Sun, 23 Jun 2024 19:07:39 +0000
Message-ID: <274554.c2185272931@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2185272931
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For libadwaita-based GTK 4 apps, you need to set the `color-scheme` GSettings key (from `org.gnome.desktop.interface` schema) to `'prefer-dark'`.

Any idea why this doesn't work for me? I tested it with nautilus on dwm window manager, using the [latest nixos-unstable](https://github.com/NixOS/nixpkgs/commit/a71e967ef3694799d0c418c98332f7ff4cc5f6af) branch.

![2024-06-23_20-55](https://github.com/NixOS/nixpkgs/assets/29818440/7f454d22-a6db-46ed-886c-df7e72183a23)

Currently I'm using an ugly workaround where I link `adw-gtk3`'s dark gtk.css to gtk4 config, but I'd like to remove it and properly set dark theme for gtk4 apps.
