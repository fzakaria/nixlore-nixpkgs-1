From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 07:05:29 +0000
Message-ID: <305876.rc1575752166@nixpkgs.nixlore.dev>
In-Reply-To: <305876.rc1575403962@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev> <305876.rc1575403962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#discussion_r1575752166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -67,6 +67,7 @@ let
>  
>    cxxCMakeFlags = [
>      "-DLIBCXX_CXX_ABI=${cxxabiName}"
> +    "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON"

huh. that is unfortunate. the libcxxrt is just below but it seems like they are just adding the objects and not merging archives.
