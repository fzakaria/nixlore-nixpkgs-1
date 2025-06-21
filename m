From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sat, 21 Jun 2025 19:56:13 +0000
Message-ID: <379994.rc2160135386@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138637812@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2160135386
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    libsoup_3
> +    matugen
> +    networkmanager
> +    pywal
> +    swww
> +    upower
> +    wireplumber
> +    wl-clipboard

> > > maybe make a `hyprpanel` package with the basic packages, `hyprpanelFull` with all packages and `hyprpanelInclude` (not sure about the name) which would use `wrapProgram` to add specified packages to the path of the `hyprpanel` package
> > 
> > 
> > um, why do that `Include` one? Like at THIS point you could just add the packages yourself :/
> 
> i meant a package which you can pass some packages like this: `pkgs.hyprpanelInclude.override {include=[pkgs.swww];}`

this can be done in original package, no need to make another package
