From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 22:35:00 +0000
Message-ID: <406531.rc2087725218@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087725218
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

Why not keep at the top?
