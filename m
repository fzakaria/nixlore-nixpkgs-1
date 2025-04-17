From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.edalize: 0.6.0 -> 0.6.1
Date: Thu, 17 Apr 2025 10:45:20 +0000
Message-ID: <399441.patch.db93b1e97ad5@nixpkgs.nixlore.dev>
In-Reply-To: <399441@nixpkgs.nixlore.dev>
References: <399441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399441/commits/db93b1e97ad54c0c806ab6967e71519bfaaf236f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 4a77f5cf4385..f1dfca43a7d9 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "edalize";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "olofk";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-TCMzvRWd2Fx2/7UtUGOwblLhRyTAqPp9s70Oyc3U3r0=";
+    hash = "sha256-5c3Szq0tXQdlyzFTFCla44qB/O6RK8vezVOaFOv8sw4=";
   };
 
   postPatch = ''
@@ -102,7 +102,7 @@ buildPythonPackage rec {
     description = "Abstraction library for interfacing EDA tools";
     mainProgram = "el_docker";
     homepage = "https://github.com/olofk/edalize";
-    changelog = "https://github.com/olofk/edalize/releases/tag/v${version}";
+    changelog = "https://github.com/olofk/edalize/releases/tag/${src.tag}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ astro ];
   };
