From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Thu, 25 Apr 2024 22:27:22 +0000
Message-ID: <306820.rc1580203461@nixpkgs.nixlore.dev>
In-Reply-To: <306820.rc1579845007@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.rc1579845007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1580203461
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DSRB2_ASSET_DIRECTORY=${finalAttrs.assets}/share/ringracers"
> +    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
> +    "-DSDL2_MIXER_INCLUDE_DIR=${lib.getDev SDL2_mixer}/include/SDL2"
> +    "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2}/include/SDL2"

Nice to know and will keep as-is
