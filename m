From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Sat, 17 May 2025 06:42:52 +0000
Message-ID: <389441.rc2093986306@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc2004560072@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc2004560072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2093986306
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  libappindicator,
> +  libpulseaudio,
> +  gobject-introspection,
> +  wrapGAppsHook4,
> +  ladspaPlugins,
> +  bash,
> +# noise-suppression-for-voice,
> +# pulse-vumeter,

These are optional dependencies that I was asked to add, but they are not yet packaged in nixpkgs so I just kept it commented out. Is it ok?
