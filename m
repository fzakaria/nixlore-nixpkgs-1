From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Wed, 01 May 2024 15:55:21 +0000
Message-ID: <301287.rc1586450290@nixpkgs.nixlore.dev>
In-Reply-To: <301287.rc1582490922@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev> <301287.rc1582490922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#discussion_r1586450290
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    zlib
> +    libpng
> +    SDL2
> +    SDL2_net
> +    hidapi
> +    qt6.qtbase
> +    qt6.qtwebsockets
> +  ];

`qtwayland` allow the client to use the Wayland platform plugin, without it it will only run in x11/XWayland mode.

https://nixos.org/manual/nixpkgs/unstable/#sec-language-qt
