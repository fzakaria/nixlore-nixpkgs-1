From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deepsearch-toolkit: 2.0.0 -> 2.0.1
Date: Mon, 10 Feb 2025 05:44:04 +0000
Message-ID: <380820.patch.16398cdcd42a@nixpkgs.nixlore.dev>
In-Reply-To: <380820@nixpkgs.nixlore.dev>
References: <380820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380820/commits/16398cdcd42a7dd09586beaed0c25a41feb866c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/deepsearch-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepsearch-toolkit/default.nix b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
index ba2ca3a324d7..d1b25adba3d5 100644
--- a/pkgs/development/python-modules/deepsearch-toolkit/default.nix
+++ b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "deepsearch-toolkit";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "deepsearch-toolkit";
     tag = "v${version}";
-    hash = "sha256-ObVil+0d5RIYwkz7OHJIziD3gANh9ZGN+pY9pqhY+Yg=";
+    hash = "sha256-nrz9pvyA5gPIaKt6CsJOB9cLy3sXiWW5e1Rk4vtNIY8=";
   };
 
   build-system = [
