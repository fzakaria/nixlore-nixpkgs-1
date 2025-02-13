From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lcgit: 1.0.0 -> 2.0.0
Date: Thu, 13 Feb 2025 09:09:48 +0000
Message-ID: <381687.patch.40b9513886b7@nixpkgs.nixlore.dev>
In-Reply-To: <381687@nixpkgs.nixlore.dev>
References: <381687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381687/commits/40b9513886b76f1929d197ba9a692bba12a686da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lcgit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lcgit/default.nix b/pkgs/development/python-modules/lcgit/default.nix
index c1fe8c82de4f..e7fc4a064d59 100644
--- a/pkgs/development/python-modules/lcgit/default.nix
+++ b/pkgs/development/python-modules/lcgit/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "lcgit";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "cisagov";
     repo = "lcgit";
     tag = "v${version}";
-    hash = "sha256-aMwjgN9//jAnTYnbJJvQyfE/f+5QosKxF1l4vF+3myc=";
+    hash = "sha256-unw5xY5iZlVrV01hchHS3Ar+zpF7awTAutcqndKH0Ic=";
   };
 
   postPatch = ''
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Pythonic Linear Congruential Generator iterator";
     homepage = "https://github.com/cisagov/lcgit";
-    changelog = "https://github.com/cisagov/lcgit/releases/tag/v${version}";
+    changelog = "https://github.com/cisagov/lcgit/releases/tag/${src.tag}";
     license = licenses.cc0;
     maintainers = with maintainers; [ fab ];
   };
