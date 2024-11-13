From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Wed, 13 Nov 2024 08:49:46 +0000
Message-ID: <320146.rc1839765460@nixpkgs.nixlore.dev>
In-Reply-To: <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1839765460
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      stdenv.cc.cc.libgcc
> +      fontconfig.dev
> +      libxkbcommon.dev
> +      wayland
> +      xorg.libxcb
> +      xorg.libX11
> +    ];
> +

```suggestion

  doCheck = false; # no tests

```
