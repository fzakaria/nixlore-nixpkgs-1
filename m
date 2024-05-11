From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/meson: explicitly use ambiant CMake during cross compilation
Date: Sat, 11 May 2024 11:24:43 +0000
Message-ID: <310453.rc1597429444@nixpkgs.nixlore.dev>
In-Reply-To: <310453.rc1597426673@nixpkgs.nixlore.dev>
References: <310453@nixpkgs.nixlore.dev> <310453.rc1597426673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310453#discussion_r1597429444
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
> @@ -23,6 +23,11 @@ let
>      [binaries]
>      llvm-config = 'llvm-config-native'
>      rust = ['rustc', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
> +    # Credits to Qyriad for finding the following:

Yeah, I should just co-author in the commit message.
