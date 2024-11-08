From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python312Packages.cirq-core: 1.4.1 -> 1.4.1-unstable-2024-09-21
Date: Fri, 08 Nov 2024 22:48:44 +0000
Message-ID: <354627.patch.b01b543f41ab@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/b01b543f41ab31d3411bf54ff1933f22f7a45fb4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix compatibility with numpy>=2
---
 pkgs/development/python-modules/cirq-core/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index c2e85c1f238d..e6ac6d5b5220 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "cirq-core";
-  version = "1.4.1";
+  version = "1.4.1-unstable-2024-09-21";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "quantumlib";
     repo = "cirq";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1GcRDVgYF+1igZQFlQbiWZmU1WNIJh4CcOftQe6OP6I=";
+    rev = "3fefe2984a1203c0bf647c1ea84f4882b05f8477";
+    hash = "sha256-/WDKVxNJ8pewTLAFTyAZ/nnYcJSLubEJcn7qoJslZ3U=";
   };
 
   sourceRoot = "${src.name}/${pname}";
