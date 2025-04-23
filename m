From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lib4package: 0.3.1 -> 0.3.2
Date: Wed, 23 Apr 2025 06:20:27 +0000
Message-ID: <401036.patch.37e1c3f76fc9@nixpkgs.nixlore.dev>
In-Reply-To: <401036@nixpkgs.nixlore.dev>
References: <401036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401036/commits/37e1c3f76fc9ab398ac90c238114adc0bb95ef8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib4package/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lib4package/default.nix b/pkgs/development/python-modules/lib4package/default.nix
index f0682f272979..c1ff25fb161e 100644
--- a/pkgs/development/python-modules/lib4package/default.nix
+++ b/pkgs/development/python-modules/lib4package/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "lib4package";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthonyharrison";
     repo = "lib4package";
     tag = "v${version}";
-    hash = "sha256-ZU5Lne2/xBgaFrTumWpZsuL9ckqdACrb0iRraWo+Rk0=";
+    hash = "sha256-AxAnSxm8eEnfi63SedWIdUvad1bD4g0rqBk4W/DQGHY=";
   };
 
   build-system = [
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/anthonyharrison/lib4package/releases/tag/v${version}";
+    changelog = "https://github.com/anthonyharrison/lib4package/releases/tag/${src.tag}";
     description = "Utility for handling package metadata to include in Software Bill of Materials (SBOMs";
     homepage = "https://github.com/anthonyharrison/lib4package";
     license = lib.licenses.asl20;
