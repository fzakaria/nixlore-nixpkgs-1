From: "savalet" <savinien.petitjean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox4: 4.0beta14 -> 4.0beta16
Date: Wed, 15 Jan 2025 12:26:45 +0000
Message-ID: <374040.patch.570d8932cd71@nixpkgs.nixlore.dev>
In-Reply-To: <374040@nixpkgs.nixlore.dev>
References: <374040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374040/commits/570d8932cd71e76e3025f3d6e0d71d85bfa1bd43
X-GitHub-Login: savalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winbox4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index 99576d8244e6..8c2a74aa6af7 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -18,12 +18,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "winbox";
-  version = "4.0beta14";
+  version = "4.0beta16";
 
   src = fetchurl {
     name = "WinBox_Linux-${finalAttrs.version}.zip";
     url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox_Linux.zip";
-    hash = "sha256-QfjF36OMP8fH6R2jIOOWFtheySYGiqtjA7Q4nV3EdZU=";
+    hash = "sha256-RZpsKew3BaId6+tcwUV6fniUpCH4wIP9ab6P5oE7OAk=";
   };
 
   sourceRoot = ".";
