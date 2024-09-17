From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.zeroconf: 0.133.0 -> 0.134.0
Date: Tue, 17 Sep 2024 22:02:42 +0000
Message-ID: <342665.patch.8b8ca2d02a54@nixpkgs.nixlore.dev>
In-Reply-To: <342665@nixpkgs.nixlore.dev>
References: <342665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342665/commits/8b8ca2d02a548386c3968bbc86aeaa1adf891cf1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.133.0...0.134.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.134.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index c23d94c7af64..49b28960fa99 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.133.0";
+  version = "0.134.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-nS3zr+56K819GujzA4uLqcZJb4OxbAOV3FfxssDEEQA=";
+    hash = "sha256-ka0d/lBGpHVXeW0cuRU1oVlN0jjh2uHQrttyzjRQKLc=";
   };
 
   build-system = [
