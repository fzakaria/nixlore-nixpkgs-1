From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cables: 0.5.6 -> 0.5.7
Date: Wed, 26 Feb 2025 16:29:00 +0000
Message-ID: <385290.patch.246e09d8b620@nixpkgs.nixlore.dev>
In-Reply-To: <385290@nixpkgs.nixlore.dev>
References: <385290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385290/commits/246e09d8b62048aebb531edae3a40c75857683fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cables/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
index 7d13cacc17ea..4eef4162ac9e 100644
--- a/pkgs/by-name/ca/cables/package.nix
+++ b/pkgs/by-name/ca/cables/package.nix
@@ -7,12 +7,12 @@
 
 let
   pname = "cables";
-  version = "0.5.6";
+  version = "0.5.7";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/cables-gl/cables_electron/releases/download/v${version}/cables-${version}-linux-x64.AppImage";
-    sha256 = "sha256-9kbGcyLl9VC8GJfGB6d5njyIefR0hmMjL/z8E2BnHsQ=";
+    sha256 = "sha256-J/2XIzUeJkgra7bCmQkzAplr4VT8TEbuhed9iN3zyvA=";
   };
 
   appimageContents = appimageTools.extract {
