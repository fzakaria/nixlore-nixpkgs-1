From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.langchain-core: 0.3.47 -> 0.3.49
Date: Mon, 31 Mar 2025 00:34:24 +0000
Message-ID: <394752.patch.dd676362e406@nixpkgs.nixlore.dev>
In-Reply-To: <394752@nixpkgs.nixlore.dev>
References: <394752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394752/commits/dd676362e406f297c9af6c55606a81a20e2e0ac8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-core/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index bf00fa2feba1..0903e6d2d509 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.3.47";
+  version = "0.3.49";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-UUsT8RvBK4TJNrAwXjv/LPzHrgTEoSewUb+8pHG6Xa8=";
+    hash = "sha256-s1vZ7G6Wzywf3euwX/RdCPkgzxvZTYVG0udGpHTIiQc=";
   };
 
   sourceRoot = "${src.name}/libs/core";
@@ -93,8 +93,8 @@ buildPythonPackage rec {
     });
 
     updateScript = {
-       command = [./update.sh ];
-       supportedFeatures = [ "commit"];
+      command = [ ./update.sh ];
+      supportedFeatures = [ "commit" ];
     };
   };
 
