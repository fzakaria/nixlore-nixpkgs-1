From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.marko: 2.1.2 -> 2.1.3
Date: Sat, 12 Apr 2025 05:03:19 +0000
Message-ID: <398064.patch.d56986f88c65@nixpkgs.nixlore.dev>
In-Reply-To: <398064@nixpkgs.nixlore.dev>
References: <398064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398064/commits/d56986f88c65c292ad1771293309ec09e9314e25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marko/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/marko/default.nix b/pkgs/development/python-modules/marko/default.nix
index 5e99fca5a400..fc566be08b39 100644
--- a/pkgs/development/python-modules/marko/default.nix
+++ b/pkgs/development/python-modules/marko/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "marko";
-  version = "2.1.2";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "marko";
     tag = "v${version}";
-    hash = "sha256-KqdBYmlVs00atXy7MSsriRBnL7w13io2oFZ0IyJ2Om4=";
+    hash = "sha256-rYWBVcDUH0vNPDxSIwiRSWFfPZ7ahe4Z+Sl96tNMDN8=";
   };
 
   build-system = [
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     ++ optional-dependencies.codehilite;
 
   meta = {
-    changelog = "https://github.com/frostming/marko/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/frostming/marko/blob/${src.tag}/CHANGELOG.md";
     description = "Markdown parser with high extensibility";
     homepage = "https://github.com/frostming/marko";
     license = lib.licenses.mit;
