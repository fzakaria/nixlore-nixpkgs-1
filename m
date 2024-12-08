From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Sun, 08 Dec 2024 20:39:37 +0000
Message-ID: <354184.rc1875039459@nixpkgs.nixlore.dev>
In-Reply-To: <354184.rc1874598011@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev> <354184.rc1874598011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#discussion_r1875039459
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    let
> +      # Required by glassgtk3
> +      libPath = lib.makeLibraryPath [
> +        libGL
> +        gtk3
> +        glib
> +        libXtst
> +      ];

Welcome to Java — otherwise it complains about `glassgtk3`
