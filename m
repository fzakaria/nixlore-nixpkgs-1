From: =?utf-8?q?Tim_H=C3=A4ring?= <tim@haering.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] torchcrepe: 0.0.23 -> 0.0.24
Date: Fri, 06 Jun 2025 09:51:04 +0000
Message-ID: <414476.patch.8a7942eb573e@nixpkgs.nixlore.dev>
In-Reply-To: <414476@nixpkgs.nixlore.dev>
References: <414476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414476/commits/8a7942eb573e85e3635d89e316ce7fce314869e8
X-GitHub-Login: tim-goto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchcrepe/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/torchcrepe/default.nix b/pkgs/development/python-modules/torchcrepe/default.nix
index d292f0de81e1..86fb24eb3875 100644
--- a/pkgs/development/python-modules/torchcrepe/default.nix
+++ b/pkgs/development/python-modules/torchcrepe/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage {
   pname = "torchcrepe";
-  version = "0.0.23";
+  version = "0.0.24";
   pyproject = true;
   build-system = [ setuptools ];
 
@@ -24,9 +24,9 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "maxrmorrison";
     repo = "torchcrepe";
-    # No releases: https://github.com/maxrmorrison/torchcrepe/commit/e2c305878ec7a89aec85a01f8d223a75a36d30b6
-    rev = "e2c305878ec7a89aec85a01f8d223a75a36d30b6";
-    hash = "sha256-fhBU5KFDNDG4g4KNivE/dRpMPyu1QNa9xKN6HIz3tK4=";
+    # No releases: https://github.com/maxrmorrison/torchcrepe/commit/19e2ec3d494c0797a5ff2a11408ec5838fba6681
+    rev = "19e2ec3d494c0797a5ff2a11408ec5838fba6681";
+    hash = "sha256-w2T8D3ATCHVBCBhMdLSYdV0yb9vUYwZLz+B2X2gteEU=";
   };
 
   dependencies = [
