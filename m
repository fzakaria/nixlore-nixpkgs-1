From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 26 Mar 2024 00:17:18 +0000
Message-ID: <299049.rc1538392387@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.df69ac58f030@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.df69ac58f030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1538392387
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openctm/package.nix b/pkgs/by-name/op/openctm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  makeFlags = [
> +    "BINDIR=$(bin)/bin/"
> +    "INCDIR=$(dev)/include/"
> +    "LIBDIR=$(out)/lib/"
> +    "MAN1DIR=$(man)/share/man//man1"
> +  ];
> +
> +  makefile = if stdenv.isDarwin then "Makefile.macosx" else "Makefile.linux";

NB: I didn't test on darwin
