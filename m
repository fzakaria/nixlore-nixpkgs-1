From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Sun, 10 Mar 2024 10:29:02 +0000
Message-ID: <293890.rc1518815620@nixpkgs.nixlore.dev>
In-Reply-To: <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1518815620
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [ perl ];
> +
> +  CFLAGS = "-fcommon -O2";
> +
> +  configureFlags = [ "--with-erlangstorage" ];
> +
> +  installPhase = ''

What is wrong with default `make install`? https://github.com/PhirePhly/aprx/blob/2c84448fe6d897980234961a87ee4c1d4fad69ec/Makefile.in#L118C1-L118C8
