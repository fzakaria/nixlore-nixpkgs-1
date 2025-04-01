From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pynmeagps: 1.0.46 -> 1.0.48
Date: Tue, 01 Apr 2025 21:32:29 +0000
Message-ID: <395306.patch.aaf92e571229@nixpkgs.nixlore.dev>
In-Reply-To: <395306@nixpkgs.nixlore.dev>
References: <395306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395306/commits/aaf92e571229c204ad873bd3ab2a7b84da3599ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/semuconsulting/pynmeagps/compare/refs/tags/v1.0.46...v1.0.48

Changelog: https://github.com/semuconsulting/pynmeagps/releases/tag/v1.0.48
---
 pkgs/development/python-modules/pynmeagps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
index 629dbc39f29a..39ef190cebfa 100644
--- a/pkgs/development/python-modules/pynmeagps/default.nix
+++ b/pkgs/development/python-modules/pynmeagps/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pynmeagps";
-  version = "1.0.46";
+  version = "1.0.48";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "semuconsulting";
     repo = "pynmeagps";
     tag = "v${version}";
-    hash = "sha256-xTgUGr1ZFmQQBGTbD5rtIkg7uQZoAa+8+bUNHYDc3iA=";
+    hash = "sha256-6zU874k2i3X+/whrdIwxbLoBfiiwEAVgKteER3x0Yr4=";
   };
 
   build-system = [ setuptools ];
