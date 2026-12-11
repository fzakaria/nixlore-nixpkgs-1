From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hidapi: 0.15.0 -> 0.16.0
Date: Fri, 11 Dec 2026 18:08:44 +0000
Message-ID: <600939.patch.b869af79742e@nixpkgs.nixlore.dev>
In-Reply-To: <600939@nixpkgs.nixlore.dev>
References: <600939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600939/commits/b869af79742e14f5b1ed94cbd056a147bd789514
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hidapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hidapi/default.nix b/pkgs/development/python-modules/hidapi/default.nix
index d57c747bafe4..3d829b9e708a 100644
--- a/pkgs/development/python-modules/hidapi/default.nix
+++ b/pkgs/development/python-modules/hidapi/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "hidapi";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7LwmXL6Le4h1X0IeC6JfCECR7FUMK5D/no3dT81UAxE=";
+    hash = "sha256-tcBYY9K+rNR6hZsuoWGFLlt+CO8YQw/o8wXsUoMTLNw=";
   };
 
   build-system = [
