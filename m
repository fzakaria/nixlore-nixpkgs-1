From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: init at 1.1.1
Date: Sun, 10 Mar 2024 17:40:30 +0000
Message-ID: <294768.rc1518907462@nixpkgs.nixlore.dev>
In-Reply-To: <294768.rc1518900974@nixpkgs.nixlore.dev>
References: <294768@nixpkgs.nixlore.dev> <294768.rc1518900974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294768#discussion_r1518907462
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extractpdfmark/package.nix b/pkgs/by-name/ex/extractpdfmark/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-pNc/SWAtQWMbB2+lIQkJdBYSZ97iJXK71mS59qQa7Hs=";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake pkg-config ];
> +  buildInputs = [ ghostscript poppler texlive.combined.scheme-minimal ];
> +
> +  preConfigure = ''
> +    sh ./autogen.sh

Indeed, I can use it if I create an empty `config.rpath`. Done.
