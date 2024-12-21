From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Relax replace-fail in tests
Date: Sat, 21 Dec 2024 23:13:21 +0000
Message-ID: <366358.rc1894701040@nixpkgs.nixlore.dev>
In-Reply-To: <366358.rc1894696263@nixpkgs.nixlore.dev>
References: <366358@nixpkgs.nixlore.dev> <366358.rc1894696263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366358#discussion_r1894701040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -307,8 +307,8 @@ stdenv.mkDerivation (finalAttrs: {
>        ; do
>        echo "PATCH: $f"
>        substituteInPlace $f \
> -        --replace-fail 'Starting llvm::' 'Starting {{.*}}' \

Yeah, it's certainly not worth expending a lot of effort here, for sure. I'm in process of ascertaining and will update.
