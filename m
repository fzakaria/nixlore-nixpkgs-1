From: "savalet" <savinien.petitjean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] winbox4: 4.0beta12 -> 4.0beta14
Date: Sat, 14 Dec 2024 17:52:24 +0000
Message-ID: <365223.patch.fdfa26f53bbe@nixpkgs.nixlore.dev>
In-Reply-To: <365223@nixpkgs.nixlore.dev>
References: <365223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365223/commits/fdfa26f53bbe033f9a1f9657ddf6d13fdc7ac202
X-GitHub-Login: savalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winbox4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index 49002ed2af02..1e3425186417 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -18,12 +18,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "winbox";
-  version = "4.0beta12";
+  version = "4.0beta14";
 
   src = fetchurl {
     name = "WinBox_Linux-${finalAttrs.version}.zip";
     url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox_Linux.zip";
-    hash = "sha256-zmGJr6HQ5/KWOKUJ0iPqRuhQ0/PpVwKsGPcoeklzg2I=";
+    hash = "sha256-QfjF36OMP8fH6R2jIOOWFtheySYGiqtjA7Q4nV3EdZU=";
   };
 
   sourceRoot = ".";
