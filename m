From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 14:43:21 +0000
Message-ID: <406531.rc2089122796@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087725218@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087725218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089122796
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
> @@ -1,32 +1,154 @@
> -# Exposed as cudaPackages.backendStdenv.
> -# This is what nvcc uses as a backend,
> -# and it has to be an officially supported one (e.g. gcc11 for cuda11).
> -#
> -# It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
> -# when linked with other C++ libraries.
> -# E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++

counter-argument: at the top the reader discovers what's this for as soon as the open the file; I'd maybe even go the opposite way, and add a `::` type signature of the "return" value of the file at the very top before the comment
