From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-nolibc
Date: Wed, 06 Aug 2025 13:33:06 +0000
Message-ID: <380604.c3160200356@nixpkgs.nixlore.dev>
In-Reply-To: <380604@nixpkgs.nixlore.dev>
References: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-3160200356
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to fix this by disabling `builtins/os_version_check.c`? We'll need `compiler-rt-nolibc` to work to build Bionic from source.

See also https://github.com/llvm/llvm-project/issues/127227
