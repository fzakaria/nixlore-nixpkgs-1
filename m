From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 20:52:17 +0000
Message-ID: <277966.rc1439083370@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1439079546@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1439079546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1439083370
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      hash = "sha256-SYDoqGlsROHX1a0jJX11F+yp6CeFK+tZbYOOnScC6Ig=";
> +  };
> +
> +  preConfigure = ''
> +    chmod +x configure
> +  '';
> +
> +  buildInputs = [ perl538Packages.LocaleGettext ];

dc3dd needs of [perl-locale-gettext](https://github.com/BlackArch/blackarch/blob/cbfe41345380c0b9d72b1e193da8acdd76822cb8/packages/dc3dd/PKGBUILD#L12) dependency that should correspond to `perl538Packages.LocaleGettext`.
