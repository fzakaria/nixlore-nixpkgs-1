From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 29 Feb 2024 22:17:26 +0000
Message-ID: <290526.rc1508257285@nixpkgs.nixlore.dev>
In-Reply-To: <290526.rc1503890419@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.rc1503890419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1508257285
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    feh
> +    acpi
> +    rofi
> +    xorg.libX11
> +    xorg.libXft
> +    xorg.libXinerama
> +    xorg.xsetroot
> +  ];

Those deps are binaries, they are doing nothing here.

They're only used in some auxiliary scripts, which aren't packaged as part of this expression; this package is only building dwm.
