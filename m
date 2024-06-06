From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-06-25
Date: Thu, 06 Jun 2024 00:02:51 +0000
Message-ID: <317593.patch.e66e67ef402a@nixpkgs.nixlore.dev>
In-Reply-To: <317593@nixpkgs.nixlore.dev>
References: <317593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317593/commits/e66e67ef402a7edc13819127eb9ee8d4c8ac5abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index c113f365aef5..076ff4201b19 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -10,13 +10,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chirp";
-  version = "0.4.0-unstable-2024-05-24";
+  version = "0.4.0-unstable-2024-06-25";
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "e17c021ba4fc39eea8a2a1de37ef04a0d1253090";
-    hash = "sha256-YvIRo7g9fxnlf8og5CM2JLf8DeADVkcHdvb4ppS1veE=";
+    rev = "2645364d27b852231ae1de68a32fa43f5deb3bb5";
+    hash = "sha256-2NNPx5JXFhSmazJujcA8zOhT9NYheg6fxBsdnT0sPQ4=";
   };
   buildInputs = [
     glib
