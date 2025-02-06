From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: 0.20.3 -> 0.20.4
Date: Thu, 06 Feb 2025 17:39:05 +0000
Message-ID: <377530.rc1945163003@nixpkgs.nixlore.dev>
In-Reply-To: <377530.rc1945153534@nixpkgs.nixlore.dev>
References: <377530@nixpkgs.nixlore.dev> <377530.rc1945153534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377530#discussion_r1945163003
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
> @@ -75,6 +75,7 @@ rustPlatform.buildRustPackage rec {
>        dbus
>        fontconfig
>      ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ]

ah ty good to know
