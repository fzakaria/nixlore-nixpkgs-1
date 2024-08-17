From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 17:18:12 +0000
Message-ID: <335384.rc1720806601@nixpkgs.nixlore.dev>
In-Reply-To: <335384.rc1720792165@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev> <335384.rc1720792165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#discussion_r1720806601
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -42,27 +42,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      pcre2
> +      jack2
> +      libpcap
> +      libslirp
> +      qt5.qtbase
> +      qt5.qttools
> +    ]
> +    ++ lib.optional stdenv.isLinux alsa-lib

Thanks for this - also, great work re the SDK changes, it's going to be a huge improvement! 💯
