From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysuezv2: 2.0.4 -> 2.0.5
Date: Sun, 18 May 2025 07:16:30 +0000
Message-ID: <408267.patch.a8941e9bee7b@nixpkgs.nixlore.dev>
In-Reply-To: <408267@nixpkgs.nixlore.dev>
References: <408267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408267/commits/a8941e9bee7b028a114d937e36a03c1b5e11c56a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jb101010-2/pySuez/compare/refs/tags/2.0.4...refs/tags/2.0.5

Changelog: https://github.com/jb101010-2/pySuez/releases/tag/2.0.5
---
 pkgs/development/python-modules/pysuezv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysuezv2/default.nix b/pkgs/development/python-modules/pysuezv2/default.nix
index fb5a0cc45c5c..347a212e9446 100644
--- a/pkgs/development/python-modules/pysuezv2/default.nix
+++ b/pkgs/development/python-modules/pysuezv2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pysuezv2";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "jb101010-2";
     repo = "pySuez";
     tag = version;
-    hash = "sha256-/VgZjYWMvZYXAvt14VABKXp8Ok8EpxDsMqPl8lmUCq8=";
+    hash = "sha256-U5INSk3tcEgDJyRx17YaSDjPWgNwGeHIs2VB87E0l44=";
   };
 
   build-system = [ hatchling ];
