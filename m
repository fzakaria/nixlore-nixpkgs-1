From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Tue, 21 May 2024 14:03:08 +0000
Message-ID: <305127.rc1608395153@nixpkgs.nixlore.dev>
In-Reply-To: <305127.patch.a7440c78739f@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev> <305127.patch.a7440c78739f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#discussion_r1608395153
X-GitHub-Login: SuperSandro2000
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

Maybe we could slim this down to libsystemd?
