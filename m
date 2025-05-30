From: "viitorags" <viitorags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 22:19:55 +0000
Message-ID: <412473.rc2116789815@nixpkgs.nixlore.dev>
In-Reply-To: <412473.rc2116670110@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.rc2116670110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116789815
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace install.sh --replace /usr/local $out
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt
> +    mkdir -p $out/bin
> +    ./install.sh
> +  '';

Thanks a lot, after taking a closer look, I realized I was making a mistake. I managed to use what you recommended, and it worked!
