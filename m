From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sat, 03 Feb 2024 19:55:05 +0000
Message-ID: <281805.rc1477119537@nixpkgs.nixlore.dev>
In-Reply-To: <281805.rc1477067866@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.rc1477067866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1477119537
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config autoconf automake makeWrapper ];
> +  buildInputs = [ curl gtk3 ncurses ];
> +
> +  # remove the denied setting of setuid bit permission
> +  patches = [ ./0001-remove_setuid.patch ];
> +
> +  preConfigure = ''

I haven't tried  `autoreconfHook` before. I'll implement it right away. Thanks for your help!
