From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.svg-path: 6.2 -> 6.3
Date: Sat, 02 Nov 2024 17:18:48 +0000
Message-ID: <353174.patch.ce0110db4389@nixpkgs.nixlore.dev>
In-Reply-To: <353174@nixpkgs.nixlore.dev>
References: <353174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353174/commits/ce0110db43890330c6a3bb509624c93d3e91252b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/regebro/svg.path/compare/6.2...6.3
---
 pkgs/development/python-modules/svg-path/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/svg-path/default.nix b/pkgs/development/python-modules/svg-path/default.nix
index 9f9cca8b929d..1d2ff7122d27 100644
--- a/pkgs/development/python-modules/svg-path/default.nix
+++ b/pkgs/development/python-modules/svg-path/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "svg.path";
-  version = "6.2";
+  version = "6.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GiFZ+duJjfk8RjfP08yvfaH9Bz9Z+ppZUMc+RtSqGso=";
+    hash = "sha256-6Td0CjFqf+yGrNIXq2Im4RL1EygHhSQSa7fqnb57Gt4=";
   };
 
   nativeCheckInputs = [
