From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] attract-mode: use sfml_2
Date: Fri, 07 Mar 2025 00:25:10 +0000
Message-ID: <387764.patch.4e80b4cc4eae@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/4e80b4cc4eae0472223578a736644c3634afc4a2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attract-mode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/attract-mode/package.nix b/pkgs/by-name/at/attract-mode/package.nix
index 2e3117b04db8..b769b674a039 100644
--- a/pkgs/by-name/at/attract-mode/package.nix
+++ b/pkgs/by-name/at/attract-mode/package.nix
@@ -9,7 +9,7 @@
   libarchive,
   libjpeg,
   libGLU,
-  sfml,
+  sfml_2,
   zlib,
   openal,
   fontconfig,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
       libarchive
       libjpeg
       libGLU
-      sfml
+      sfml_2
       zlib
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
