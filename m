From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastexcel: 0.13.0 -> 0.14.0
Date: Wed, 30 Apr 2025 10:53:47 +0000
Message-ID: <403021.patch.7cc6471a87b2@nixpkgs.nixlore.dev>
In-Reply-To: <403021@nixpkgs.nixlore.dev>
References: <403021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403021/commits/7cc6471a87b2d5feb1d95d7034bec98c80e4c37f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ToucanToco/fastexcel/compare/refs/tags/v0.13.0...refs/tags/v0.14.0

Changelog: https://github.com/ToucanToco/fastexcel/releases/tag/v0.14.0
---
 pkgs/development/python-modules/fastexcel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
index fab2a08df7c8..2f771895d8ab 100644
--- a/pkgs/development/python-modules/fastexcel/default.nix
+++ b/pkgs/development/python-modules/fastexcel/default.nix
@@ -22,19 +22,19 @@
 
 buildPythonPackage rec {
   pname = "fastexcel";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ToucanToco";
     repo = "fastexcel";
     tag = "v${version}";
-    hash = "sha256-o2+LNpl431/l4YL5/jnviDwZ5D+WjcFRoNV5hLuvRhM=";
+    hash = "sha256-sBpefpJm8b+6WQeO7zqihFDYPRnMZUQFSapcDkqekI0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-VZoloGsYLAHqeqRkeZi0PZUpN/i+bWlebzL4wDZNHeo=";
+    hash = "sha256-gwLVxW9ETzvnI0tE8EWr8pUtvsBAQ/tC4tgEso15N3M=";
   };
 
   nativeBuildInputs = [
