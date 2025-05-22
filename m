From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.functions-framework: 3.8.2 -> 3.8.3
Date: Thu, 22 May 2025 19:31:57 +0000
Message-ID: <409864.patch.03d30e41968a@nixpkgs.nixlore.dev>
In-Reply-To: <409864@nixpkgs.nixlore.dev>
References: <409864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409864/commits/03d30e41968ac535c5821b0f5d3dc63b97888efc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GoogleCloudPlatform/functions-framework-python/compare/v3.8.2...v3.8.3

Changelog: https://github.com/GoogleCloudPlatform/functions-framework-python/blob/v3.8.3/CHANGELOG.md
---
 .../python-modules/functions-framework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/functions-framework/default.nix b/pkgs/development/python-modules/functions-framework/default.nix
index b9df27a48b5f..c519ba0a70fb 100644
--- a/pkgs/development/python-modules/functions-framework/default.nix
+++ b/pkgs/development/python-modules/functions-framework/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "functions-framework";
-  version = "3.8.2";
+  version = "3.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "functions-framework-python";
     rev = "v${version}";
-    hash = "sha256-wLL8VWhRb3AEa41DO/mwx3G0AwmLACiXeDvo+LEq1xM=";
+    hash = "sha256-kfoSGe08vCOXunzFH5FA7/NesOwAklfChKeoIfBXBlQ=";
   };
 
   build-system = [ setuptools ];
