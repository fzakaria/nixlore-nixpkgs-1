From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Sat, 09 Nov 2024 02:40:56 +0000
Message-ID: <312424.rc1835228995@nixpkgs.nixlore.dev>
In-Reply-To: <312424.patch.c548504474ae@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.patch.c548504474ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1835228995
X-GitHub-Login: natsukium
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

```suggestion
  addDriverRunpath,
```
see ofborg eval error.

Besides this, LGTM.
