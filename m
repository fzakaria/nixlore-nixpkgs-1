From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] opendungeons: use sfml_2
Date: Fri, 07 Mar 2025 00:25:13 +0000
Message-ID: <387764.patch.b3ca3224db01@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/b3ca3224db01cdfde42a5416362e78aa923e78c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendungeons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index d26b29df2f51..8af16ad1da9e 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -13,7 +13,7 @@
   boost183,
   ois,
   openal,
-  sfml,
+  sfml_2,
 
   # passthru
   unstableGitUpdater,
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     ogre'
     ois
     openal
-    sfml
+    sfml_2
   ];
 
   cmakeFlags = [
