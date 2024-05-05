From: "Ayman Bagabas" <ayman.bagabas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inconsolata-lgc: 1.3 -> 1.6.1
Date: Sun, 05 May 2024 21:24:20 +0000
Message-ID: <309381.patch.cafbdbf0cedd@nixpkgs.nixlore.dev>
In-Reply-To: <309381@nixpkgs.nixlore.dev>
References: <309381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309381/commits/cafbdbf0ceddee83e23b3f4a0b1b85ca83c2f611
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/inconsolata/lgc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/inconsolata/lgc.nix b/pkgs/data/fonts/inconsolata/lgc.nix
index 945fafcfcc52..57287f167777 100644
--- a/pkgs/data/fonts/inconsolata/lgc.nix
+++ b/pkgs/data/fonts/inconsolata/lgc.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "inconsolata-lgc";
-  version = "1.3";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "MihailJP";
     repo = "Inconsolata-LGC";
-    rev = "8adfef7a7316fcd2e9a5857054c7cdb2babeb35d";
-    sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
+    rev = "LGC-1.6.1";
+    sha256 = "JP5i6aI7KRgrtOFFJOnichzRxJX4nE8cbKNbBLggzVk=";
   };
 
   nativeBuildInputs = [ fontforge ];
