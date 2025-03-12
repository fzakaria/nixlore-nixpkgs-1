From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Wed, 12 Mar 2025 11:08:20 +0000
Message-ID: <389089.rc1991233927@nixpkgs.nixlore.dev>
In-Reply-To: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1991233927
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    libGLU
> +    libogg
> +
> +    xorg.libXinerama
> +    xorg.libXrandr
> +    xorg.libX11
> +    xorg.libXext # Needed for DPMS
> +    xorg.libXvMC

These most likely go in buildInputs, not nativeBuildInputs
