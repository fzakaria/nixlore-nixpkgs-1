From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytest-codspeed: 3.1.0 -> 3.1.1
Date: Wed, 08 Jan 2025 08:35:25 +0000
Message-ID: <372064.patch.4aad3f0cee4f@nixpkgs.nixlore.dev>
In-Reply-To: <372064@nixpkgs.nixlore.dev>
References: <372064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372064/commits/4aad3f0cee4f5d57a274cd34c0e95375716d0019
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CodSpeedHQ/pytest-codspeed/compare/refs/tags/v3.1.0...v3.1.1

Changelog: https://github.com/CodSpeedHQ/pytest-codspeed/releases/tag/v3.1.1
---
 pkgs/development/python-modules/pytest-codspeed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
index fa51231c2f37..2c16d9998837 100644
--- a/pkgs/development/python-modules/pytest-codspeed/default.nix
+++ b/pkgs/development/python-modules/pytest-codspeed/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-codspeed";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CodSpeedHQ";
     repo = "pytest-codspeed";
     tag = "v${version}";
-    hash = "sha256-A8H8gx+g2Fcf+aapahnAiVBt5vUzPc1SW4scOmSjI0g=";
+    hash = "sha256-JmOKIuSL2xRubMeBlA6Wx+3Oer8jVubA+9UYhaRcYWs=";
   };
 
   build-system = [ hatchling ];
