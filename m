From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-nolibc
Date: Wed, 06 Aug 2025 11:02:20 +0000
Message-ID: <380604.c3159659952@nixpkgs.nixlore.dev>
In-Reply-To: <380604@nixpkgs.nixlore.dev>
References: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-3159659952
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `clangNoCompilerRtWithLibc` and disabling sanitizers on `isAndroid` seems to make `pkgsCross.aarch64-android.llvmPackages.compiler-rt-libc` build up to https://github.com/NixOS/nixpkgs/issues/269077

Also `pkgsCross.aarch64-android.stdenv.cc` still depends on `pkgsCross.aarch64-android.llvmPackages.compiler-rt-no-libc` for whatever reason.
