From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sensorpush-api: 2.1.2 -> 2.1.3
Date: Fri, 13 Jun 2025 04:03:43 +0000
Message-ID: <416326.patch.97e2ac42313a@nixpkgs.nixlore.dev>
In-Reply-To: <416326@nixpkgs.nixlore.dev>
References: <416326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416326/commits/97e2ac42313a2fd9fdff9242587df8e34ad088fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sstallion/sensorpush-api/compare/refs/tags/v2.1.2...refs/tags/v2.1.3

Changelog: https://github.com/sstallion/sensorpush-api/blob/v2.1.3/CHANGELOG.md
---
 .../development/python-modules/sensorpush-api/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sensorpush-api/default.nix b/pkgs/development/python-modules/sensorpush-api/default.nix
index bcb72414c4de..d4d9cb64784e 100644
--- a/pkgs/development/python-modules/sensorpush-api/default.nix
+++ b/pkgs/development/python-modules/sensorpush-api/default.nix
@@ -12,22 +12,18 @@
 
 buildPythonPackage rec {
   pname = "sensorpush-api";
-  version = "2.1.2";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sstallion";
     repo = "sensorpush-api";
     tag = "v${version}";
-    hash = "sha256-0cB0F1Clf3rpAOSTa/YcEMchBIQv+0cQwsGE1qlroKA=";
+    hash = "sha256-T/qROLlzgiRN4T8lwyXoD/8EtTqQY2+D8AXNKu5MeNE=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "urllib3"
-  ];
-
   dependencies = [
     aiohttp
     pydantic
