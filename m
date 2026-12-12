From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.7.3 -> 5.7.5
Date: Sat, 12 Dec 2026 13:14:12 +0000
Message-ID: <601341.patch.d0971dd16e16@nixpkgs.nixlore.dev>
In-Reply-To: <601341@nixpkgs.nixlore.dev>
References: <601341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601341/commits/d0971dd16e16a4f8de852dc3dbf1d26bbdd8e04b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v5.7.3...v5.7.5

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v5.7.5
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index cc2d0d4f6993..1966c81cc0f1 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.7.3";
+  version = "5.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GgWFb0bQ//E3eInNCC8TKU1L4d/hoFDLDQ+edNhYl8M=";
+    hash = "sha256-u9cDvD5/soRwyNpgnfWhw8qTk1W0keTTGm+fe+Le2Uc=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
