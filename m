From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminator: 2.1.4 -> 2.1.5
Date: Sat, 24 May 2025 03:12:10 +0000
Message-ID: <410389.patch.6d354996bbcb@nixpkgs.nixlore.dev>
In-Reply-To: <410389@nixpkgs.nixlore.dev>
References: <410389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410389/commits/6d354996bbcb11ceb25a1122e8a42fa8a4e4c443
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminator/package.nix b/pkgs/by-name/te/terminator/package.nix
index 56aba34e433c..ef0f20639709 100644
--- a/pkgs/by-name/te/terminator/package.nix
+++ b/pkgs/by-name/te/terminator/package.nix
@@ -16,13 +16,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "terminator";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "gnome-terminator";
     repo = "terminator";
     tag = "v${version}";
-    hash = "sha256-0468d/sAM/UOiaSspwWaOGogoE8/Idth0G4CMCXWFFo=";
+    hash = "sha256-RM/7jUWGDV0EdMyMeLsCrvevH+5hZSJVAKmtalxNKG8=";
   };
 
   nativeBuildInputs = [
@@ -78,7 +78,7 @@ python3.pkgs.buildPythonApplication rec {
       quadkonsole, etc. in that the main focus is arranging terminals in grids
       (tabs is the most common default method, which Terminator also supports).
     '';
-    changelog = "https://github.com/gnome-terminator/terminator/releases/tag/v${version}";
+    changelog = "https://github.com/gnome-terminator/terminator/releases/tag/${src.tag}";
     homepage = "https://github.com/gnome-terminator/terminator";
     license = licenses.gpl2;
     maintainers = with maintainers; [ bjornfor ];
