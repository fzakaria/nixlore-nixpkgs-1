From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: init at 2.30.52
Date: Sun, 09 Feb 2025 03:18:26 +0000
Message-ID: <380523.rc1947997101@nixpkgs.nixlore.dev>
In-Reply-To: <380523.patch.65f3e6c9b368@nixpkgs.nixlore.dev>
References: <380523@nixpkgs.nixlore.dev> <380523.patch.65f3e6c9b368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380523#discussion_r1947997101
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      SDL2_image = replaceSDL2 SDL2_image;
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +      monado = replaceSDL2 monado;
> +    };
> +
> +  meta = {
> +    description = "An SDL2 compatibility layer that uses SDL3 behind the scenes.";

Why? That is the exact description on the [GitHub page](https://github.com/libsdl-org/sdl2-compat) for the library.
