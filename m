From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] sfml: applied `nixfmt-rfc-style`
Date: Thu, 16 May 2024 09:03:07 +0000
Message-ID: <312161.patch.043ce09b3d7e@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/043ce09b3d7e0ccd9dae431290cbbaebb4deab7c
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfml/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 8770065041f1..be5719afad97 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -73,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       url = "https://patch-diff.githubusercontent.com/raw/SFML/SFML/pull/2835.patch";
       hash = "sha256-kdOAXR9YPQllx64z9dgwCV+vy0cJvIsZZboZKFc4Q8Q=";
-      excludes = [ "changelog.md" "CMakeLists.txt" ];
+      excludes = [
+        "changelog.md"
+        "CMakeLists.txt"
+      ];
     })
     ./CMakeLists.txt-pkgconfig.patch
   ];
@@ -87,7 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ drawbu astsmtl ];
+    maintainers = with lib.maintainers; [
+      drawbu
+      astsmtl
+    ];
     platforms = lib.platforms.unix;
   };
 })
