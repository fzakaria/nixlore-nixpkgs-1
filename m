From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Wed, 01 May 2024 10:28:23 +0000
Message-ID: <301287.rc1586147345@nixpkgs.nixlore.dev>
In-Reply-To: <301287.rc1582490922@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev> <301287.rc1582490922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#discussion_r1586147345
X-GitHub-Login: TomaSajt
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

Looks like this is not mentioned anywhere upstream.
Is this just so that it gets added to `QT_PLUGIN_PATH` and `NIXPKGS_QT6_QML_IMPORT_PATH`, and that makes it work on wayland?
