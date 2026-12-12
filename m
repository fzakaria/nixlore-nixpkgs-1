From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-otbr-api: 3.1.0 -> 3.2.0
Date: Sat, 12 Dec 2026 10:59:40 +0000
Message-ID: <601246.patch.b34853386d9f@nixpkgs.nixlore.dev>
In-Reply-To: <601246@nixpkgs.nixlore.dev>
References: <601246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601246/commits/b34853386d9f7b7c59770584042119960bcf5ddc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-otbr-api/compare/3.1.0...3.2.0

Changelog: https://github.com/home-assistant-libs/python-otbr-api/releases/tag/3.2.0
---
 pkgs/development/python-modules/python-otbr-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
index 41eccf9b080f..39a26508f413 100644
--- a/pkgs/development/python-modules/python-otbr-api/default.nix
+++ b/pkgs/development/python-modules/python-otbr-api/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-otbr-api";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-otbr-api";
     tag = finalAttrs.version;
-    hash = "sha256-rmq6B36MyRrbjh32DK+EN/vIATexo20v00uLp1wMp8g=";
+    hash = "sha256-GaYzRI1q+7udZd+SfjKB3LJ61KsI44Q5pR8itaJ374I=";
   };
 
   build-system = [ setuptools ];
