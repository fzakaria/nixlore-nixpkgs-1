From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Tue, 21 May 2024 14:13:41 +0000
Message-ID: <305127.rc1608412002@nixpkgs.nixlore.dev>
In-Reply-To: <305127.rc1608395153@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev> <305127.rc1608395153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#discussion_r1608412002
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-sound/package.nix b/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    glib
> +    gobject-introspection
> +    libayatana-common
> +    libgee
> +    libnotify
> +    libpulseaudio
> +    libxml2
> +    systemd

A `libsystemd` doesn't seem to exist.
