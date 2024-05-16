From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sfml: 2.5.1 -> 2.6.1; csfml: 2.5.2 -> 2.6.1
Date: Thu, 16 May 2024 10:16:29 +0000
Message-ID: <312161.rc1603062134@nixpkgs.nixlore.dev>
In-Reply-To: <312161.patch.8fd5b41eb5d1@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev> <312161.patch.8fd5b41eb5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161#discussion_r1603062134
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
> @@ -18,42 +17,32 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ freetype libjpeg openal flac libvorbis glew ]
>      ++ lib.optional stdenv.isLinux udev
> -    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libXrandr libXrender xcbutilimage ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libXrandr libXrender xcbutilimage libXcursor]

```suggestion
    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libXrandr libXrender xcbutilimage libXcursor ]
```
