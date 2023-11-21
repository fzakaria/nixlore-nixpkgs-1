From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] Fixing whitespace in cp-p
Date: Tue, 21 Nov 2023 17:30:41 +0000
Message-ID: <269005.patch.d85a01103e57@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/d85a01103e574d0e3b3f860a58080d731577363a
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp-p/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cp/cp-p/package.nix b/pkgs/by-name/cp/cp-p/package.nix
index 43bbfc42bbf4..f055d8cdbed8 100644
--- a/pkgs/by-name/cp/cp-p/package.nix
+++ b/pkgs/by-name/cp/cp-p/package.nix
@@ -10,10 +10,10 @@ stdenv.mkDerivation {
     owner = "Naheel-Azawy";
     repo = "cp-p";
     rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
-    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";
+    hash = "sha256-OB6evgfRaEVKL07sOUPsBsWB+9w6gmyjJK6nNsZdKM4=";
   };
-  
-  makeFlags = [ "PREFIX=$(out)" "BINPREFIX=$(PREFIX)/bin" ]; 
+
+  makeFlags = [ "PREFIX=$(out)" "BINPREFIX=$(PREFIX)/bin" ];
 
   meta = {
     homepage = "https://github.com/Naheel-Azawy/cp-p";
@@ -21,5 +21,5 @@ stdenv.mkDerivation {
     license = with lib.licenses; [ gpl3Only ];
     maintainers = with lib.maintainers; [ deadendpl ];
     platforms = lib.platforms.all;
-  }; 
+  };
 }
