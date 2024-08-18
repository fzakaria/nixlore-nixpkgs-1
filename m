From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 15:47:49 +0000
Message-ID: <335625.rc1721006751@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1721003633@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1721003633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721006751
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,117 @@
> [...]
> +                type = lib.types.str;
> +                description = "The comment field of the desktop entry file.";
> +                example = "An intelligent dynamic tiling Wayland compositor managed by UWSM.";
> +              };
> +              compositorBinPath = lib.mkOption {
> +                type = lib.types.path;
> +                description = ''
> +                  The wayland-compositor binary path that will be called by UWSM.

Done.
