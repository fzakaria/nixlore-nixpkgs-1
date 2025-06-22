From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] raysession: use pyliblo3
Date: Sun, 22 Jun 2025 06:40:04 +0000
Message-ID: <418925.patch.56157c3f8528@nixpkgs.nixlore.dev>
In-Reply-To: <418925@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925/commits/56157c3f8528351fa70616d971511e86231244e9
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/raysession/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index 38c6b78d72d7..ad6ae6e03dd9 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -3,7 +3,7 @@
   fetchurl,
   buildPythonApplication,
   libjack2,
-  pyliblo,
+  pyliblo3,
   pyqt5,
   which,
   bash,
@@ -39,8 +39,8 @@ buildPythonApplication rec {
     libjack2
     bash
   ];
-  propagatedBuildInputs = [
-    pyliblo
+  dependencies = [
+    pyliblo3
     pyqt5
   ];
 
