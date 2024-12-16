From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.tencentcloud-sdk-python: 3.0.1281 -> 3.0.1282
Date: Mon, 16 Dec 2024 16:27:11 +0000
Message-ID: <365645.patch.9fb8d9cbfcaa@nixpkgs.nixlore.dev>
In-Reply-To: <365645@nixpkgs.nixlore.dev>
References: <365645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365645/commits/9fb8d9cbfcaa79677e33e8e72624197d797db4d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1281...3.0.1282

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1282/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index d841f57ce13d..3117476c27ba 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1281";
+  version = "3.0.1282";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-pB/PqYlegoO8E2mAeCSyg3YnePjbKdpw9bVlSR4MjTU=";
+    hash = "sha256-d9zi0pnpZwC1uTWT+223U+KUvlvztdKh09J5Y1vgryc=";
   };
 
   build-system = [ setuptools ];
