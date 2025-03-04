From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 12:30:25 +0000
Message-ID: <384531.rc1979332020@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1978324368@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1978324368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979332020
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    hash = "sha256-FpC66nGytN7ZiVEmzdvAOhAAsCfQmaT7RmnE0j1zsZ8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    sdl3
> +    cmake
> +    ninja
> +    validatePkgConfig

~~i can remove ninja but sdl3 is a build dependency. besides that I'm using `sdl3.meta.platforms` in `sdl3-image.meta`~~
