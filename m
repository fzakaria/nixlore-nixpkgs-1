From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 10 Apr 2024 17:51:02 +0000
Message-ID: <271534.rc1559857040@nixpkgs.nixlore.dev>
In-Reply-To: <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1559857040
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -37,6 +46,15 @@ llvmPackages.stdenv.mkDerivation rec {
>      cp -r lib $out
>    '';

I know that this wasn't caused by your change, nevertheless we should keep the pre-/post-phase hooks for `checkPhase` and `installPhase`. See https://nix.dev/tutorials/packaging-existing-software#phases-and-hooks
