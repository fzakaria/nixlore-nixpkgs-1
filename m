From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 23:43:26 +0000
Message-ID: <298451.rc1536939414@nixpkgs.nixlore.dev>
In-Reply-To: <298451.rc1536712718@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.rc1536712718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536939414
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, rocmUpdateScript
> +, cmake
> +, rocm-cmake
> +, clr
> +, rocrand
> +, gtest
> +, gbenchmark
> +, buildTests ? false

Actually, I decided to `rm -r` the subdirectory inside of it and `rmdir $out/bin` so that it starts failing loudly again if there's more stuff added in there.

I've also updated the derivation for rocRAND, same story.
