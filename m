From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Bump
Date: Thu, 14 Dec 2023 22:12:08 +0000
Message-ID: <274313.patch.3aaf308fccc2@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/3aaf308fccc2769c4c99ba4c2466ec42747197ac
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 323684212a5f..a6096561cfe7 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -60,11 +60,12 @@ stdenv.mkDerivation {
            CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp \
            LD=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}ld
 
-    $CC || true
-    $CXX || true
-    $LINK || true
-    $CPP || true
-    $LD || true
+    $CC --version
+    $CXX --version
+    g++ --version
+    $LINK --version
+    $CPP --version
+    $LD --version
 
     export QMAKE_CC=$CC
     export QMAKE_CXX=$CXX
