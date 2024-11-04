From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Mon, 04 Nov 2024 16:58:15 +0000
Message-ID: <326699.rc1828066400@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1828066400
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,227 @@
> [...]
> +    (lib.cmakeBool "SDL_WAYLAND" waylandSupport)
> +    (lib.cmakeBool "SDL_WAYLAND_LIBDECOR" libdecorSupport)
> +    (lib.cmakeBool "SDL_X11" x11Support)
> +
> +    (lib.cmakeBool "SDL_TESTS" finalAttrs.finalPackage.doCheck)
> +  ];
> +
> +  # testautomation & testautomation-no-simd fail

They run successfully on my machine with the current version.
