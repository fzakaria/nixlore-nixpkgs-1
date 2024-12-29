From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deebot-client: 9.4.0 -> 10.0.1
Date: Sun, 29 Dec 2024 17:43:58 +0000
Message-ID: <369194.patch.0d7e7ec81925@nixpkgs.nixlore.dev>
In-Reply-To: <369194@nixpkgs.nixlore.dev>
References: <369194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369194/commits/0d7e7ec81925a0c026fa0ff5d5cc4486be3b90d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deebot-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index f5dc398478a7..3eae6e2b9222 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "deebot-client";
-  version = "9.4.0";
+  version = "10.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "DeebotUniverse";
     repo = "client.py";
     tag = version;
-    hash = "sha256-hJGE9D0rsYKrd4XZIrOOnwaQlq75Qy4S8681wjr4VDs=";
+    hash = "sha256-EpoBBfYwh7TMxo6BmZ2TQzyQqMC1WIoDUabSQPyM3U0=";
   };
 
   pythonRelaxDeps = [
