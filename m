From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] klee: add mainProgram
Date: Mon, 15 Apr 2024 07:22:45 +0000
Message-ID: <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
In-Reply-To: <304204@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204/commits/bc9fffbb3b62a9894c3bcd49356f09cb02adafd6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index a8e7261fb2fb..fb02c6d40b9d 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -129,6 +129,7 @@ llvmPackages.stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    mainProgram = "klee";
     description = "Symbolic virtual machine built on top of LLVM";
     longDescription = ''
       KLEE is a symbolic virtual machine built on top of the LLVM compiler
