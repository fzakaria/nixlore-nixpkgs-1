From: "municorn" <municorn@musicaloft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update municorn
Date: Sat, 26 Apr 2025 02:57:11 +0000
Message-ID: <401935.patch.040b39c5b5ec@nixpkgs.nixlore.dev>
In-Reply-To: <401935@nixpkgs.nixlore.dev>
References: <401935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401935/commits/040b39c5b5ec3feff1a89d2e390c7b4f477cb1da
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 14 ++++++++------
 pkgs/applications/kde/palapeli.nix |  2 +-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f076a7d3e83..a867cf018761 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9383,12 +9383,6 @@
     name = "Martin Hardselius";
     keys = [ { fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; } ];
   };
-  harrisonthorne = {
-    email = "harrisonthorne@proton.me";
-    github = "muni-corn";
-    githubId = 33523827;
-    name = "Harrison Thorne";
-  };
   harryposner = {
     email = "nixpkgs@harryposner.com";
     github = "harryposner";
@@ -16417,6 +16411,14 @@
     githubId = 5047140;
     name = "Victor Collod";
   };
+  municorn = {
+    name = "municorn";
+    email = "municorn@musicaloft.com";
+    github = "muni-corn";
+    githubId = 33523827;
+    matrix = "@municorn:matrix.org";
+    keys = [ { fingerprint = "2686 7D83 CD74 CCEF 192F  052E 4B21 310A 52B1 5162"; } ];
+  };
   munksgaard = {
     name = "Philip Munksgaard";
     email = "philip@munksgaard.me";
diff --git a/pkgs/applications/kde/palapeli.nix b/pkgs/applications/kde/palapeli.nix
index 43c5134343a8..b6752063f539 100644
--- a/pkgs/applications/kde/palapeli.nix
+++ b/pkgs/applications/kde/palapeli.nix
@@ -26,6 +26,6 @@ mkDerivation {
     description = "Single-player jigsaw puzzle game";
     mainProgram = "palapeli";
     license = with lib.licenses; [ gpl2 ];
-    maintainers = with lib.maintainers; [ harrisonthorne ];
+    maintainers = with lib.maintainers; [ municorn ];
   };
 }
