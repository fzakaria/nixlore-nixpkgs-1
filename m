From: "tarc" <tarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `llvmPackages.stdenv` should be an actual Clang/LLVM toolchain
Date: Thu, 04 Jun 2026 22:36:27 +0000
Message-ID: <277564.c4626609163@nixpkgs.nixlore.dev>
In-Reply-To: <277564@nixpkgs.nixlore.dev>
References: <277564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277564#issuecomment-4626609163
X-GitHub-Login: tarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file referred by @aaronmondal:
- https://github.com/TraceMachina/nativelink/blob/main/tools/llvmStdenv.nix

Is missing due to commit:
- https://github.com/TraceMachina/nativelink/commit/ae71bc8d31533492e37ed0b6d058564e2611dc66

The file is now:
- https://github.com/TraceMachina/nativelink/blob/main/local-remote-execution/overlays/stdenv.nix
