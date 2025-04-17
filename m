From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.0.1359 -> 3.0.1360
Date: Thu, 17 Apr 2025 06:42:08 +0000
Message-ID: <399397.patch.68bcb9aff407@nixpkgs.nixlore.dev>
In-Reply-To: <399397@nixpkgs.nixlore.dev>
References: <399397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399397/commits/68bcb9aff4074dba85a58a47fa3fc4a5c18e4a86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1359...refs/tags/3.0.1360

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1360/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 8cd85e9e711f..5d064afbee02 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1359";
+  version = "3.0.1360";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-ey1bFsaEbetTLDtmTO3xFtAO1OeChS9lJf23cXGyG5Q=";
+    hash = "sha256-qjJhGXtDnEkJ8/zRAZGjAhB9cBR1owPM+GQERs1CyCE=";
   };
 
   build-system = [ setuptools ];
