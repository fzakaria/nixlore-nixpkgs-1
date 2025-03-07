From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] marble-marcher-ce: use sfml_2
Date: Fri, 07 Mar 2025 00:25:15 +0000
Message-ID: <387764.patch.d5ed683190d8@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/d5ed683190d8d480f327c6a200ca887fab7ba3d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marble-marcher-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/marble-marcher-ce/package.nix b/pkgs/by-name/ma/marble-marcher-ce/package.nix
index 4532d6225b2e..bff892e6c6c5 100644
--- a/pkgs/by-name/ma/marble-marcher-ce/package.nix
+++ b/pkgs/by-name/ma/marble-marcher-ce/package.nix
@@ -13,7 +13,7 @@
   eigen,
   glew,
   glm,
-  sfml,
+  sfml_2,
 
   makeDesktopItem,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     eigen
     glew
     glm
-    sfml
+    sfml_2
   ];
 
   installFlags = [ "DESTDIR=$(out)" ];
