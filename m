From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchio: 0.20.4 -> 0.20.6
Date: Thu, 10 Apr 2025 05:38:36 +0000
Message-ID: <397592.patch.93b811ea64e0@nixpkgs.nixlore.dev>
In-Reply-To: <397592@nixpkgs.nixlore.dev>
References: <397592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397592/commits/93b811ea64e089ece4e8909442e7af0dd993005c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchio/default.nix b/pkgs/development/python-modules/torchio/default.nix
index 3627c923ad6f..7a28e16e06c7 100644
--- a/pkgs/development/python-modules/torchio/default.nix
+++ b/pkgs/development/python-modules/torchio/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "torchio";
-  version = "0.20.4";
+  version = "0.20.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fepegar";
     repo = "torchio";
     tag = "v${version}";
-    hash = "sha256-pcUc0pnpb3qQLMOYU9yh7cljyCQ+Ngf8fJDcrRrK8LQ=";
+    hash = "sha256-240MM9w0AdhaUp70JrkmKGQI1abrFrbfybCF4wYX8fg=";
   };
 
   build-system = [
@@ -80,7 +80,7 @@ buildPythonPackage rec {
   meta = {
     description = "Medical imaging toolkit for deep learning";
     homepage = "https://torchio.readthedocs.io";
-    changelog = "https://github.com/TorchIO-project/torchio/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/TorchIO-project/torchio/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.bcdarwin ];
   };
