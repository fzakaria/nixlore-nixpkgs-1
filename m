From: "AnyTimeTraveler" <AnyTimeTraveler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sun, 21 Apr 2024 12:52:57 +0000
Message-ID: <304603.rc1573742730@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1573583336@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1573583336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573742730
X-GitHub-Login: AnyTimeTraveler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # WINIT_UNIX_BACKEND=wayland
> +    wayland
> +
> +    # WINIT_UNIX_BACKEND=x11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXi
> +    xorg.libX11

Ah, I did not know these libraries were available outside of the xorg package.
Will change in amended commit to keep commit-count down.
