From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren: 0.4.5 -> 0.5.2
Date: Mon, 23 Dec 2024 16:51:34 +0000
Message-ID: <367693.patch.2723f9066303@nixpkgs.nixlore.dev>
In-Reply-To: <367693@nixpkgs.nixlore.dev>
References: <367693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367693/commits/2723f90663031476cc02126b8ea3239c14e6e725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gren/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gren/generated-package.nix b/pkgs/by-name/gr/gren/generated-package.nix
index 5fb245debbf9..6906bbb6b636 100644
--- a/pkgs/by-name/gr/gren/generated-package.nix
+++ b/pkgs/by-name/gr/gren/generated-package.nix
@@ -32,11 +32,11 @@
 }:
 mkDerivation {
   pname = "gren";
-  version = "0.4.5";
+  version = "0.5.2";
   src = fetchgit {
     url = "https://github.com/gren-lang/compiler.git";
-    sha256 = "0hbxzn14m9y7sqwk347yj7hblwmj5fyzmy7kjqc8zjd63gmrkdh8";
-    rev = "0efe25e3f48663a36eec525d2df0d957f53c9b4e";
+    sha256 = "1mksfma6c1dn091ab4x794hs71v44bx294wbn80qfc5kgrrl5lf4";
+    rev = "ee19481f5715b78cad8be09e29e56dcb82d65f4f";
     fetchSubmodules = true;
   };
   isLibrary = false;
