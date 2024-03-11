From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Mon, 11 Mar 2024 17:47:04 +0000
Message-ID: <293890.rc1520162733@nixpkgs.nixlore.dev>
In-Reply-To: <293890.rc1518813769@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.rc1518813769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1520162733
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = [ perl ];
> +
> +  CFLAGS = "-fcommon -O2";
> +
> +  configureFlags = [ "--with-erlangstorage" ];

huh?  what's the point of this?  pulling in another lib function a future reader has to look up seems like adding complexity for no gain.
