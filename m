From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wldash: init at 0.3.0
Date: Tue, 21 May 2024 10:29:34 +0000
Message-ID: <313098.rc1608061269@nixpkgs.nixlore.dev>
In-Reply-To: <313098.patch.52de80df9a96@nixpkgs.nixlore.dev>
References: <313098@nixpkgs.nixlore.dev> <313098.patch.52de80df9a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313098#discussion_r1608061269
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wldash/package.nix b/pkgs/by-name/wl/wldash/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  fontconfig,
> +  libffi,
> +  libpulseaudio,
> +  libxkbcommon,
> +  pkg-config,
> +  rustPlatform,
> +  wayland,
> +  enable-alsa-widget ? true,

Usually these overrides are camelCased
