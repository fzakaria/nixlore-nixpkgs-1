From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 18:29:53 +0000
Message-ID: <384531.rc1979996533@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1979978254@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1979978254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979996533
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # enable imageio backend
> +    (lib.cmakeBool "SDLIMAGE_BACKEND_IMAGEIO" enableImageIO)
> +    # enable tests
> +    (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
> +  ];
> +
> +  strictDeps = true;
> +

I've added this. however isn't doCheck set to true by default nowadays?
