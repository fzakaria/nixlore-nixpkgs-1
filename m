From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gtklock: 3.0.0 -> 4.0.0 and plugins
Date: Wed, 13 Nov 2024 15:46:38 +0000
Message-ID: <350671.rc1840649580@nixpkgs.nixlore.dev>
In-Reply-To: <350671.rc1840525189@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev> <350671.rc1840525189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671#discussion_r1840649580
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gtk3

I guess we will only ever have a handful of modules so updating `gtk3` to `gtk4` in some future shouldn't be too hard anyway
