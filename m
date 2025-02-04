From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/haskell-packages.nix: llvm 12 -> llvm 15
Date: Tue, 04 Feb 2025 15:28:05 +0000
Message-ID: <379039.c2634314331@nixpkgs.nixlore.dev>
In-Reply-To: <379039@nixpkgs.nixlore.dev>
References: <379039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379039#issuecomment-2634314331
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You did touch `ghc924Binary` which is used to bootstrap GHC. The default `useLLVM` flag in that expression is actually not quite correct, so it pulls in LLVM unnecessarily.

Gotcha

> Neither 9.2.4 nor 9.6.6 use the LLVM backend for aarch64-linux.

So what GHC < 9.2 uses the LLVM backend on aarch64-linux and which packages are used by that version? I'd like to know so I can properly test it.
