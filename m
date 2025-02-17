From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.xfdesktop: 4.20.0 -> 4.20.1
Date: Mon, 17 Feb 2025 13:45:02 +0000
Message-ID: <382822.patch.9e699a062f2a@nixpkgs.nixlore.dev>
In-Reply-To: <382822@nixpkgs.nixlore.dev>
References: <382822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382822/commits/9e699a062f2a2f2c6135db93a1acf8c01b323f18
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfdesktop/-/compare/xfdesktop-4.20.0...xfdesktop-4.20.1
---
 pkgs/desktops/xfce/core/xfdesktop/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfdesktop/default.nix b/pkgs/desktops/xfce/core/xfdesktop/default.nix
index 0f6e6ef70ee3..09acb879664b 100644
--- a/pkgs/desktops/xfce/core/xfdesktop/default.nix
+++ b/pkgs/desktops/xfce/core/xfdesktop/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkXfceDerivation,
-  fetchpatch,
   exo,
   gtk3,
   libxfce4ui,
@@ -18,18 +17,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfdesktop";
-  version = "4.20.0";
+  version = "4.20.1";
 
-  sha256 = "sha256-80g3lk1TkQI0fbYf2nXs36TrPlaGTHgH6k/TGOzRd3w=";
-
-  patches = [
-    # Fix monitor chooser UI resource path
-    # https://gitlab.xfce.org/xfce/xfdesktop/-/merge_requests/181
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/xfce/xfdesktop/-/commit/699e21b062f56bdc0db192bfe036420b2618612e.patch";
-      hash = "sha256-YTtXF+OJMHn6KY2xui1qGZ04np9a60asne+8ZS/dujs=";
-    })
-  ];
+  sha256 = "sha256-QBzsHXEdTGj8PlgB+L/TJjxAVksKqf+9KrRN3YaBf44=";
 
   buildInputs = [
     exo
