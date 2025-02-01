From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.incomfort-client: 0.6.5 -> 0.6.7
Date: Sat, 01 Feb 2025 10:38:14 +0000
Message-ID: <378506.patch.6cdc07e90f51@nixpkgs.nixlore.dev>
In-Reply-To: <378506@nixpkgs.nixlore.dev>
References: <378506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378506/commits/6cdc07e90f51f445b4ef05c4c111993fc631359c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zxdavb/incomfort-client/compare/refs/tags/v0.6.5...v0.6.7

Changelog: https://github.com/jbouwh/incomfort-client/releases/tag/v0.6.7
---
 .../python-modules/incomfort-client/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index 95817e7986ce..e2fb7bce1583 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -7,12 +7,13 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  poetry-core,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "incomfort-client";
-  version = "0.6.5";
+  version = "0.6.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,10 +22,10 @@ buildPythonPackage rec {
     owner = "zxdavb";
     repo = "incomfort-client";
     tag = "v${version}";
-    hash = "sha256-6n6uvUJm6y0AynAZMQG+NKNIIaeMSpOJqWDdpPdGy4Q=";
+    hash = "sha256-ySE2J6h1EeoN7/Y3OK6mrDrXivv9saq9ghHEFGlVlQw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [ aiohttp ];
 
