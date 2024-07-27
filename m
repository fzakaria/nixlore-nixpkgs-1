From: "0x61nas" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] c3c: add maintainer anas
Date: Sat, 27 Jul 2024 16:38:01 +0000
Message-ID: <330456.patch.49fb0494b921@nixpkgs.nixlore.dev>
In-Reply-To: <330456@nixpkgs.nixlore.dev>
References: <330456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330456/commits/49fb0494b9213f25e7865138b888781f67168924
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/c3c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index 33527459721a..89ea631a1433 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -61,7 +61,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     description = "Compiler for the C3 language";
     homepage = "https://github.com/c3lang/c3c";
     license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ luc65r ];
+    maintainers = with maintainers; [ luc65r anas ];
     platforms = platforms.all;
     mainProgram = "c3c";
   };
