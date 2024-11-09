From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Sat, 09 Nov 2024 08:44:27 +0000
Message-ID: <312424.rc1835318674@nixpkgs.nixlore.dev>
In-Reply-To: <312424.rc1835228995@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.rc1835228995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1835318674
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
> @@ -0,0 +1,176 @@
> [...]
> +  libopus,
> +  dbus,
> +  fontconfig,
> +  SDL2,
> +  bullet,
> +  openexr,
> +  sqlite,
> +  addOpenGLRunpath,

🤦🏼‍♀️ I keep forgetting that it's called something else now, maybe we should add an eval warning whenever someone uses it
