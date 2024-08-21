From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Wed, 21 Aug 2024 08:52:54 +0000
Message-ID: <335545.rc1724689008@nixpkgs.nixlore.dev>
In-Reply-To: <335545.rc1723187187@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev> <335545.rc1723187187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#discussion_r1724689008
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +      gobject-introspection
> +      libadwaita
> +      libportal
> +      libportal-gtk4
> +      xdg-desktop-portal
> +      xdg-desktop-portal-gtk
> +    ]
> +    ++ (with python3Packages; [

Yes for now it seems to include all possible dependencies that plugins might need. (plugins are python scripts that user can download at execute at program runtime when clicking some buttons in the program)
