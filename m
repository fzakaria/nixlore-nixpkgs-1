From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dbus-fast: 2.22.1 -> 2.23.0
Date: Thu, 22 Aug 2024 08:48:59 +0000
Message-ID: <336502.patch.9fe5a470fa78@nixpkgs.nixlore.dev>
In-Reply-To: <336502@nixpkgs.nixlore.dev>
References: <336502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336502/commits/9fe5a470fa78a00710b1a123e389e4cf11ddd063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.22.1...v2.23.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.23.0
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index f018af1bce0c..1ebfc70839b9 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.22.1";
+  version = "2.23.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "dbus-fast";
     rev = "refs/tags/v${version}";
-    hash = "sha256-WT32nkRcS+JFCJCZNXXFm38nzttYLsqU98tJD7YBn9w=";
+    hash = "sha256-mz4RBo2Ttj9rJ55uz3ZHWmYOHbTUAiQk1TzcjzeCOqo=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
