From: "Ivan Timokhin" <nixpkgs@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] junicode: 2.208 -> 2.209
Date: Mon, 14 Oct 2024 15:00:12 +0000
Message-ID: <348548.patch.a0682e17b7a5@nixpkgs.nixlore.dev>
In-Reply-To: <348548@nixpkgs.nixlore.dev>
References: <348548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348548/commits/a0682e17b7a5a98562391b989a8993b1a538e667
X-GitHub-Login: tikisri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/psb1558/Junicode-font/releases/tag/v2.209
---
 pkgs/data/fonts/junicode/default.nix         | 4 ++--
 pkgs/data/fonts/junicode/tex-font-path.patch | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
index c3d5fffb5a8e..5d88b2c0aed6 100644
--- a/pkgs/data/fonts/junicode/default.nix
+++ b/pkgs/data/fonts/junicode/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "junicode";
-  version = "2.208";
+  version = "2.209";
 
   src = fetchzip {
     url = "https://github.com/psb1558/Junicode-font/releases/download/v${version}/Junicode_${version}.zip";
-    hash = "sha256-uzPzZ6b/CxdcoXSsxf2Cfs9/MpcGn7pQfdwL37pbvXg=";
+    hash = "sha256-hdCDLwTiyE2ZpFgmYAX7YWCujUwozIozD+k/lCStJUg=";
   };
 
   outputs = [ "out" "doc" "tex" ];
diff --git a/pkgs/data/fonts/junicode/tex-font-path.patch b/pkgs/data/fonts/junicode/tex-font-path.patch
index 13b311b39ce6..3e0fd69b36df 100644
--- a/pkgs/data/fonts/junicode/tex-font-path.patch
+++ b/pkgs/data/fonts/junicode/tex-font-path.patch
@@ -77,7 +77,7 @@ index c01ccaf..07a99ad 100644
  
  % DECLARE THE FONTS
  
--\setmainfont{Junicode VF}[
+-\setmainfont{JunicodeVF}[
 -    ItalicFont =         {*-Italic},
 -    BoldFont =           {*},
 -    BoldItalicFont =     {*-Italic},
