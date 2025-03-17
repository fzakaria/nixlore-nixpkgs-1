From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Mon, 17 Mar 2025 14:30:21 +0000
Message-ID: <389933.rc1998869133@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc1997328621@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc1997328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r1998869133
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  env.LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    meson build --prefix=$out --libdir=$out/lib --libexecdir=$out/libexec --buildtype=release

any update on this?
