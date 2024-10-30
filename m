From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: init at 20250223
Date: Wed, 30 Oct 2024 09:49:33 +0000
Message-ID: <341767.rc1822243909@nixpkgs.nixlore.dev>
In-Reply-To: <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
References: <341767@nixpkgs.nixlore.dev> <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341767#discussion_r1822243909
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    SDL2
> +    SDL2_ttf
> +    ffmpeg
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
> +
> +  installPhase = ''

Should include runHook preInstall postInstall
