From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tencentcloud-sdk-python: 3.0.1326 -> 3.0.1327
Date: Sat, 01 Mar 2025 10:01:20 +0000
Message-ID: <386038.patch.82cd725c2b9a@nixpkgs.nixlore.dev>
In-Reply-To: <386038@nixpkgs.nixlore.dev>
References: <386038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386038/commits/82cd725c2b9aa6b202f515cf082f49aab76754f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1326...3.0.1327

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1327/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 12e948a392c4..dbcab8ff9699 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1326";
+  version = "3.0.1327";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-DbFPKt4QVe89VDkQy/d/MAXOdeg2mc5/91EAuru1AEA=";
+    hash = "sha256-2Ohp6v8CpikFyOZPu982GkoJHI7hYJQHN3HfaBp2k7A=";
   };
 
   build-system = [ setuptools ];
