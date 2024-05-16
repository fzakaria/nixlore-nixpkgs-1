From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] {csfml,sfml}: add drawbu to meta.maintainers
Date: Thu, 16 May 2024 09:03:05 +0000
Message-ID: <312161.patch.63ba29937790@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/63ba299377901b5ccdab2cc72a179e17c2c25f57
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csfml/package.nix | 2 +-
 pkgs/by-name/sf/sfml/package.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
index 65388235791d..4db1d78ba566 100644
--- a/pkgs/by-name/cs/csfml/package.nix
+++ b/pkgs/by-name/cs/csfml/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ jpdoyle ];
+    maintainers = with lib.maintainers; [ drawbu jpdoyle ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 38cd27fe151e..8770065041f1 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ astsmtl ];
+    maintainers = with lib.maintainers; [ drawbu astsmtl ];
     platforms = lib.platforms.unix;
   };
 })
