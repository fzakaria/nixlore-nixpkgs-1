From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/meson: explicitly use ambiant CMake during cross compilation
Date: Sat, 11 May 2024 11:06:46 +0000
Message-ID: <310453.rc1597426673@nixpkgs.nixlore.dev>
In-Reply-To: <310453.patch.d4c673a92bf7@nixpkgs.nixlore.dev>
References: <310453@nixpkgs.nixlore.dev> <310453.patch.d4c673a92bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310453#discussion_r1597426673
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
> @@ -23,6 +23,11 @@ let
>      [binaries]
>      llvm-config = 'llvm-config-native'
>      rust = ['rustc', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
> +    # Credits to Qyriad for finding the following:

Feels a bit weird to credit a bug's discoverer in a comment to me.  If we did that consistently there'd be so much noise.
