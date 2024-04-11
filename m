From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Thu, 11 Apr 2024 17:10:25 +0000
Message-ID: <302489.rc1561347397@nixpkgs.nixlore.dev>
In-Reply-To: <302489.rc1560924757@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev> <302489.rc1560924757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#discussion_r1561347397
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -183,41 +183,6 @@ stdenv.mkDerivation (rec {
> [...]
> -    # TODO(@rrbutani): fix/follow-up
> -    substituteInPlace unittests/TargetParser/Host.cpp \
> -      --replace "getMacOSHostVersion" "DISABLED_getMacOSHostVersion"
> -
> -    # This test fails with a `dysmutil` crash; have not yet dug into what's
> -    # going on here (TODO(@rrbutani)).
> -    rm test/tools/dsymutil/ARM/obfuscated.test
>    '' + ''

Done
