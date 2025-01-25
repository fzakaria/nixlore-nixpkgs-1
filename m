From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 20.0.0-git-2024-12-17 -> 20.0.0-git-2025-01-25
Date: Sat, 25 Jan 2025 17:50:26 +0000
Message-ID: <376724.rc1929583997@nixpkgs.nixlore.dev>
In-Reply-To: <376724.rc1929566404@nixpkgs.nixlore.dev>
References: <376724@nixpkgs.nixlore.dev> <376724.rc1929566404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376724#discussion_r1929583997
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -524,7 +529,6 @@ let
>              # prevent clang ignoring warnings / errors for unsuppored
>              # options when building & linking a source file with trailing
>              # libraries. eg: `clang -munsupported hello.c -lc`
> -            ./clang/clang-unsupported-option.patch

Done.
