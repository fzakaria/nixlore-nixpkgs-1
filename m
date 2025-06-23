From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 23 Jun 2025 00:36:04 +0000
Message-ID: <415184.rc2160549331@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2160543588@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2160543588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2160549331
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.in \
> +      --replace "install: all install-binaries install-libraries install-doc" \
> +                 "install: all install-binaries"
> +  '';
> +
> +  preConfigure = "autoconf";

Ok.
