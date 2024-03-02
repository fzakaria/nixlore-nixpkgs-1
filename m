From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] giflib: 5.2.1 -> 5.2.2, apply patch for CVE-2021-40633
Date: Sat, 02 Mar 2024 19:55:36 +0000
Message-ID: <292662.c1974893120@nixpkgs.nixlore.dev>
In-Reply-To: <292662@nixpkgs.nixlore.dev>
References: <292662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292662#issuecomment-1974893120
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `staging-next` for testing, built `imlib2`, `openimageio`, `libwebp`, `libjxl`, `leptonica`, `SDL_image`, `SDL2_image`, `gdal` successfully on macos 12 x86_64 & nixos x86_64. `openjdk` only on nixos x86_64. Built `pkgsStatic`, `pkgsi686Linux`, `pkgsCross.aarch64-multiplatform` variants.
