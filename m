From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 29 Feb 2024 22:28:59 +0000
Message-ID: <290526.rc1508266413@nixpkgs.nixlore.dev>
In-Reply-To: <290526.rc1503890419@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.rc1503890419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1508266413
X-GitHub-Login: lolbinarycat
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

hmm, it seems that is correct, i wish there was a way to package those scripts, but that would be in the domain of homeManager as far as i can tell.
