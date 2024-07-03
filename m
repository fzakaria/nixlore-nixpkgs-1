From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outguess: init at 0.4
Date: Wed, 03 Jul 2024 05:48:47 +0000
Message-ID: <323310.rc1663527459@nixpkgs.nixlore.dev>
In-Reply-To: <323310.patch.e77a61078cfb@nixpkgs.nixlore.dev>
References: <323310@nixpkgs.nixlore.dev> <323310.patch.e77a61078cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323310#discussion_r1663527459
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outguess/package.nix b/pkgs/by-name/ou/outguess/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = ''
> +    ./autogen.sh
> +    ./configure --with-generic-jconfig --prefix=$out
> +    make
> +  '';
> +
> +  installPhase = ''
> +    make install

This should be ran automatically.
