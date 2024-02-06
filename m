From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_git: 18.0.0-unstable-2023-10-04 -> 18.0.0-unstable-2023-12-13
Date: Tue, 06 Feb 2024 07:18:24 +0000
Message-ID: <286525.c1928915102@nixpkgs.nixlore.dev>
In-Reply-To: <286525@nixpkgs.nixlore.dev>
References: <286525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286525#issuecomment-1928915102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages_git.libcxx` doesn't build starting from https://github.com/llvm/llvm-project/commit/a4336f2ec1747ea234a07d683930683f67fbd655, so this PR indeed pushes the package the furthest it can.

I guess I'll test `pkgsCross` / `pkgsStatic` via ofborg, since there already was no cache for `llvmPackages_17`, and building Clang on my slow machine takes at least 4 hours.
