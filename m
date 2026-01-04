From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 04 Jan 2026 18:04:05 +0000
Message-ID: <354755.rc2659831918@nixpkgs.nixlore.dev>
In-Reply-To: <354755.rc2659712897@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.rc2659712897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r2659831918
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,11 +10,11 @@
>    enableLibcxx ? false,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    unwrapped = clang-unwrapped;

Ah, alright, I see what you mean - should be good now!
