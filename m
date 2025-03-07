From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] mars: use sfml_2
Date: Fri, 07 Mar 2025 00:25:21 +0000
Message-ID: <387764.patch.1dd1512d31a8@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/1dd1512d31a8c9315eb95d08f745c34e30a7ac2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mars/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
index 9be9c785c5bd..b69fadb84de1 100644
--- a/pkgs/by-name/ma/mars/package.nix
+++ b/pkgs/by-name/ma/mars/package.nix
@@ -6,7 +6,7 @@
   fribidi,
   libGL,
   libGLU,
-  sfml,
+  sfml_2,
   taglib,
 }:
 stdenv.mkDerivation {
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     fribidi
     libGL
     libGLU
-    sfml
+    sfml_2
     taglib
   ];
 
