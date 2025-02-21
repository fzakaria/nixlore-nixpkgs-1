From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python313Packages.tencentcloud-sdk-python: 3.0.1323 -> 3.0.1324
Date: Fri, 21 Feb 2025 02:55:02 +0000
Message-ID: <383826.patch.9b7a26f25826@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/9b7a26f25826491d0045f5c580c8f33b0019d788
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1323...3.0.1324

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1324/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 3e83faeca6fb..fa1c937dbf6a 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1323";
+  version = "3.0.1324";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-jEaOWe5N02YFyAE2zcEEYLR1o8tPBvDEdsYeVbJxyeY=";
+    hash = "sha256-EAU7jxiPqZ8odyHkWD4n+8YBMmGB4J1wKix56HNorHU=";
   };
 
   build-system = [ setuptools ];
