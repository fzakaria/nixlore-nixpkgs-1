From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetagger: 24.07.1 -> 24.12.1
Date: Sat, 14 Dec 2024 10:12:44 +0000
Message-ID: <365152.patch.951f18343684@nixpkgs.nixlore.dev>
In-Reply-To: <365152@nixpkgs.nixlore.dev>
References: <365152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365152/commits/951f18343684fc7b847dbe3b5bad34a3113cadc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acc9fe7d632e572182a110c4b59789d8e37b4fb7)
---
 pkgs/development/python-modules/timetagger/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index abcfc66cd33c..79ea29e2e4f7 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "timetagger";
-  version = "24.07.1";
+  version = "24.12.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -28,8 +28,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-zm+3vk2ZeaZjciANNVSVxDT5S2LhOAl3B4AE2RgA5Tw=";
+    tag = "v${version}";
+    hash = "sha256-d8O4wmY3eJ2HrHq6SKEoaXYAh+A+hWpN72Zfw6WyC1g=";
   };
 
   propagatedBuildInputs = [
