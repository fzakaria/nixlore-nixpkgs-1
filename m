From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Sat, 13 Apr 2024 04:28:33 +0000
Message-ID: <271534.rc1563678417@nixpkgs.nixlore.dev>
In-Reply-To: <271534.rc1559857040@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.rc1559857040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1563678417
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -37,6 +46,15 @@ llvmPackages.stdenv.mkDerivation rec {
>      cp -r lib $out
>    '';

Thanks! Added pre/post phases to checkPhase. Turns out, we do not need any modifications to the installPhase so I removed it.
