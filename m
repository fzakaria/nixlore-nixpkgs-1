From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/OWNERS: make llvm own llvm toolchain chapter
Date: Tue, 15 Apr 2025 02:16:42 +0000
Message-ID: <398741.patch.6cf59ae5a28f@nixpkgs.nixlore.dev>
In-Reply-To: <398741@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741/commits/6cf59ae5a28fcb3c74ea94267e1a775aedb58dc2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 047a5ee804b4..7ba49641ca88 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -211,6 +211,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /pkgs/development/compilers/gcc
 /pkgs/development/compilers/llvm @alyssais @RossComputerGuy @NixOS/llvm
 /pkgs/development/compilers/emscripten @raitobezarius
+/doc/toolchains/llvm.chapter.md @alyssais @RossComputerGuy @NixOS/llvm
 /doc/languages-frameworks/emscripten.section.md @raitobezarius
 
 # Audio
