From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyedflib: 0.1.40 -> 0.1.42
Date: Sat, 05 Jul 2025 18:22:08 +0000
Message-ID: <422761.patch.8c2ea4e387be@nixpkgs.nixlore.dev>
In-Reply-To: <422761@nixpkgs.nixlore.dev>
References: <422761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422761/commits/8c2ea4e387bef1bac79a635c1a1b98ca54d95084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyedflib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyedflib/default.nix b/pkgs/development/python-modules/pyedflib/default.nix
index 16609ced5ebe..462ffe9ffe2b 100644
--- a/pkgs/development/python-modules/pyedflib/default.nix
+++ b/pkgs/development/python-modules/pyedflib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyedflib";
-  version = "0.1.40";
+  version = "0.1.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "pyedflib";
     tag = "v${version}";
-    hash = "sha256-FWEd1Y883LPsPdzbjR6+emsYBMBrM33/jR8p1aIWmV4=";
+    hash = "sha256-KbySCsDjiS94U012KASRgHR2fuX090HlKUuPgsLC+xQ=";
   };
 
   build-system = [
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to read/write EDF+/BDF+ files based on EDFlib";
     homepage = "https://github.com/holgern/pyedflib";
-    changelog = "https://github.com/holgern/pyedflib/releases/tag/v${version}";
+    changelog = "https://github.com/holgern/pyedflib/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
