From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digital: 0.30 -> 0.31
Date: Tue, 03 Sep 2024 13:44:28 +0000
Message-ID: <339246.patch.94dccb4cc5df@nixpkgs.nixlore.dev>
In-Reply-To: <339246@nixpkgs.nixlore.dev>
References: <339246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339246/commits/94dccb4cc5df09d55ac9466c9f62146bd8c5f124
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/digital/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/digital/default.nix b/pkgs/applications/science/electronics/digital/default.nix
index 7619e43e8033..a929b962481b 100644
--- a/pkgs/applications/science/electronics/digital/default.nix
+++ b/pkgs/applications/science/electronics/digital/default.nix
@@ -5,8 +5,8 @@
 let
   pname = "digital";
   pkgDescription = "A digital logic designer and circuit simulator.";
-  version = "0.30";
-  buildDate = "2023-02-03T08:00:56+01:00"; # v0.30 commit date
+  version = "0.31";
+  buildDate = "2024-09-03T14:02:31+02:00"; # v0.31 commit date
 
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -35,7 +35,7 @@ maven.buildMavenPackage rec {
     owner = "hneemann";
     repo = "Digital";
     rev = "v${version}";
-    hash = "sha256-cDykYlcFvDLFBy9UnX07iCR2LCq28SNU+h9vRT/AoJM=";
+    hash = "sha256-6XaM3U1x/yvoCrkJ2nMtBmj972gCFlWn3F4DM7TLWgw=";
   };
 
   inherit mvnParameters;
@@ -71,7 +71,7 @@ maven.buildMavenPackage rec {
     description = pkgDescription;
     mainProgram = "digital";
     license = licenses.gpl3Only;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = platforms.all;
     maintainers = with maintainers; [ Dettorer ];
   };
 }
