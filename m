From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm-sdl-cpp: mark as not compiling on darwin
Date: Sun, 23 Mar 2025 08:38:37 +0000
Message-ID: <392047.rc2009048540@nixpkgs.nixlore.dev>
In-Reply-To: <392047.rc2008914154@nixpkgs.nixlore.dev>
References: <392047@nixpkgs.nixlore.dev> <392047.rc2008914154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392047#discussion_r2009048540
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
> @@ -60,5 +60,6 @@ stdenv.mkDerivation {
>      maintainers = with lib.maintainers; [ fgaz ];
>      mainProgram = "projectMSDL";
>      platforms = lib.platforms.all;
> +    badPlatforms = lib.platforms.darwin;

Thanks for the detailed explanation! That cleared things up quite a bit. I hope I could resolve this with how I marked the package as broken.
