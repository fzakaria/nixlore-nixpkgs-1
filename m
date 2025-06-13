From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.tencentcloud-sdk-python: 3.0.1395 -> 3.0.1396
Date: Fri, 13 Jun 2025 07:25:08 +0000
Message-ID: <416367.patch.c18aaec92af1@nixpkgs.nixlore.dev>
In-Reply-To: <416367@nixpkgs.nixlore.dev>
References: <416367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416367/commits/c18aaec92af1780afab1cc677b1c1e6423d4a278
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1395...refs/tags/3.0.1396

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1396/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 735766db7e95..5cae095b8f78 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1395";
+  version = "3.0.1396";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-vT9NkhRYRxeBlj98QRYLGdFuaya2ekGlRSqotTi4aMQ=";
+    hash = "sha256-2sL9ulaEIeWQoi5RDA9Q4n058LKUyqSiitGurE5jLSY=";
   };
 
   build-system = [ setuptools ];
