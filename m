From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: drop Firefox and Thunderbird from checklist
Date: Sun, 29 Jun 2025 15:02:17 +0000
Message-ID: <421017.patch.3e14707013f7@nixpkgs.nixlore.dev>
In-Reply-To: <421017@nixpkgs.nixlore.dev>
References: <421017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421017/commits/3e14707013f719d9dc2390d3b7952cb6ff6e0eeb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't been done for the last few releases, there haven't
been any problems, and documentation should match reality.  Last time
Thunderbird broke there was a patch for it that could be backported.
---
 pkgs/development/compilers/rust/1_88.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/1_88.nix b/pkgs/development/compilers/rust/1_88.nix
index 2bf2a6c2875f..fef90efe0927 100644
--- a/pkgs/development/compilers/rust/1_88.nix
+++ b/pkgs/development/compilers/rust/1_88.nix
@@ -7,7 +7,6 @@
 # 2. The LLVM version used for building should match with rust upstream.
 #    Check the version number in the src/llvm-project git submodule in:
 #    https://github.com/rust-lang/rust/blob/<version-tag>/.gitmodules
-# 3. Firefox and Thunderbird should still build on x86_64-linux.
 
 {
   stdenv,
