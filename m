From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Thu, 22 Aug 2024 14:18:16 +0000
Message-ID: <332035.rc1727151889@nixpkgs.nixlore.dev>
In-Reply-To: <332035.rc1726495377@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev> <332035.rc1726495377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1727151889
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
> @@ -37,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.maintainers.sander
>        lib.maintainers.emily
>      ];
> +    mainProgram = "resample-sndfile";

No, it’s the correct commit. The tools were not being built before.
