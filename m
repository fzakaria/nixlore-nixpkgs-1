From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 18 Oct 2023 22:42:17 +0000
Message-ID: <261150.rc1364648942@nixpkgs.nixlore.dev>
In-Reply-To: <261150.rc1364625692@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.rc1364625692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1364648942
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -26,7 +27,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ wrapQtAppsHook cmake ninja pkg-config ];
> -  buildInputs = [ eigen zlib libpng boost guile qtbase ]
> +  buildInputs = [ eigen zlib libpng boost guile python3 qtbase ]

This likely could be done, but it seems strange to exclude python to me.
