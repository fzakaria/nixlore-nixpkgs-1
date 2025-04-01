From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sensorpush-api: 2.1.1 -> 2.1.2
Date: Tue, 01 Apr 2025 03:43:42 +0000
Message-ID: <395065.patch.eb9eeb317889@nixpkgs.nixlore.dev>
In-Reply-To: <395065@nixpkgs.nixlore.dev>
References: <395065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395065/commits/eb9eeb3178899b20ce6a2102747f99d1e76da253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sstallion/sensorpush-api/compare/refs/tags/v2.1.1...v2.1.2

Changelog: https://github.com/sstallion/sensorpush-api/blob/v2.1.2/CHANGELOG.md
---
 .../development/python-modules/sensorpush-api/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sensorpush-api/default.nix b/pkgs/development/python-modules/sensorpush-api/default.nix
index ec0a254577ba..bcb72414c4de 100644
--- a/pkgs/development/python-modules/sensorpush-api/default.nix
+++ b/pkgs/development/python-modules/sensorpush-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "sensorpush-api";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sstallion";
     repo = "sensorpush-api";
     tag = "v${version}";
-    hash = "sha256-Gkvd0MbySk4jdl+hJd0wFGqj2/qOkq/jThe+5b4n0XM=";
+    hash = "sha256-0cB0F1Clf3rpAOSTa/YcEMchBIQv+0cQwsGE1qlroKA=";
   };
 
   build-system = [ setuptools ];
@@ -28,10 +28,6 @@ buildPythonPackage rec {
     "urllib3"
   ];
 
-  pythonRemoveDeps = [
-    "aenum" # https://github.com/sstallion/sensorpush-api/pull/3
-  ];
-
   dependencies = [
     aiohttp
     pydantic
