From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.getmac: 0.9.4 -> 0.9.5
Date: Sat, 03 Aug 2024 18:23:47 +0000
Message-ID: <332044.patch.49c723ce1ef2@nixpkgs.nixlore.dev>
In-Reply-To: <332044@nixpkgs.nixlore.dev>
References: <332044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332044/commits/49c723ce1ef295fc9454c7ef93bf47c1b92cd11e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GhostofGoes/getmac/compare/refs/tags/0.9.4...0.9.5

Changelog: https://github.com/GhostofGoes/getmac/blob/0.9.5/CHANGELOG.md
---
 pkgs/development/python-modules/getmac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 141a6c44d27d..4c3339e7580a 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "getmac";
-  version = "0.9.4";
+  version = "0.9.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "GhostofGoes";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-B9agBmSrD3ZhqpGclZdMQNRSLSkepR6iduP1yrYz9tU=";
+    hash = "sha256-ZbTCbbASs7+ChmgcDePXSbiHOst6/eCkq9SiKgYhFyM=";
   };
 
   nativeCheckInputs = [
