From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.willow: 1.9.0 -> 1.10.0
Date: Fri, 25 Apr 2025 20:08:16 +0000
Message-ID: <401869.patch.927e4d8665d0@nixpkgs.nixlore.dev>
In-Reply-To: <401869@nixpkgs.nixlore.dev>
References: <401869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401869/commits/927e4d8665d0e197b334546f4c0a75d959784285
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/willow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index 6dbd88fbcb1c..984446b8faea 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "willow";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "wagtail";
     repo = "Willow";
     tag = "v${version}";
-    hash = "sha256-H/UXE6gA6x849aqBcUgl3JYZ87OMNpuFyWGSsgqW1Rk=";
+    hash = "sha256-eJqrBopHsiI7jbM80x2lI5+aLSOPFuFZD/0fx6tLVnQ=";
   };
 
   build-system = [ flit-core ];
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python image library that sits on top of Pillow, Wand and OpenCV";
     homepage = "https://github.com/torchbox/Willow/";
-    changelog = "https://github.com/wagtail/Willow/releases/tag/v${version}";
+    changelog = "https://github.com/wagtail/Willow/releases/tag/${src.tag}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ desiderius ];
   };
