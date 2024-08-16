From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Fri, 16 Aug 2024 16:33:58 +0000
Message-ID: <335099.rc1720068526@nixpkgs.nixlore.dev>
In-Reply-To: <335099.rc1719939426@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev> <335099.rc1719939426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720068526
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -112,17 +116,18 @@ stdenv.mkDerivation rec {
> [...]
> +      pkg-config
> +      scons
> +      ### test
>        alsa-lib
>        libGL
> +      vulkan-loader
> +    ]
> +    ++ lib.optionals withX11 [

You're right.
