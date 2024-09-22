From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.9.2 -> 0.10
Date: Sun, 22 Sep 2024 16:53:33 +0000
Message-ID: <343282.rc1770593616@nixpkgs.nixlore.dev>
In-Reply-To: <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
References: <343282@nixpkgs.nixlore.dev> <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343282#discussion_r1770593616
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
> @@ -1,53 +1,88 @@
> [...]
> +    libmpdclient
> +    ncurses
> +    readline
> +    libiconv
> +    icu
> +    curl
> +  ] ++ lib.optional visualizerSupport fftw
>      ++ lib.optional taglibSupport taglib;

´nixfmt-rfc-style` is happy with everything, except to combine these two lines into one. The way you did it is more readable in my opinion, though, so ¯\\\_(ツ)\_/¯
