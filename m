From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Thu, 21 Mar 2024 11:08:10 +0000
Message-ID: <271085.rc1533674847@nixpkgs.nixlore.dev>
In-Reply-To: <271085.rc1533592784@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev> <271085.rc1533592784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#discussion_r1533674847
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -68,16 +68,17 @@
> [...]
>    # on splicing. Splicing will evaluate the adjacent (pkgsHostTarget) llvmPackages
>    # which is sometimes problematic: llvmPackages.clang looks at targetPackages.stdenv.cc
> -  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we explicitly
> -  # take buildPackages.llvmPackages, this is no problem because
> -  # `buildPackages.targetPackages.stdenv.cc == stdenv.cc` relative to us. Working
> -  # around this is important, because systemd is in the dependency closure of
> -  # GHC via emscripten and jdk.
> +  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we

This is out of scope for this PR. Please open an RFC.
