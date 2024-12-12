From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: Split tablegen into its own derivation
Date: Thu, 12 Dec 2024 19:18:02 +0000
Message-ID: <362384.rc1882751470@nixpkgs.nixlore.dev>
In-Reply-To: <362384.rc1879394070@nixpkgs.nixlore.dev>
References: <362384@nixpkgs.nixlore.dev> <362384.rc1879394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362384#discussion_r1882751470
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -382,7 +382,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCAN_TARGET_i386=false"
>    ] ++ optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [

Ack. So, sounds like we're settled on the current approach anyway. If there is something unaddressed please can you signpost it?
