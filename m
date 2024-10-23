From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] djhtml: 3.0.6 -> 3.0.7
Date: Wed, 23 Oct 2024 05:46:52 +0000
Message-ID: <350641.patch.13202afc5ba5@nixpkgs.nixlore.dev>
In-Reply-To: <350641@nixpkgs.nixlore.dev>
References: <350641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350641/commits/13202afc5ba567d0d8a0d7bb1421399cc07b1eec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/djhtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
index 0d30fc4f3800..1c5895466555 100644
--- a/pkgs/development/tools/djhtml/default.nix
+++ b/pkgs/development/tools/djhtml/default.nix
@@ -5,7 +5,7 @@
 }:
 buildPythonApplication rec {
   pname = "djhtml";
-  version = "3.0.6";
+  version = "3.0.7";
 
   format = "setuptools";
   disabled = pythonOlder "3.7";
@@ -14,7 +14,7 @@ buildPythonApplication rec {
     owner = "rtts";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-3bviLyTLpHcAUWAaAmNZukWBDwFs8yFOAxl2bSk9GNY=";
+    hash = "sha256-W93J3UFUrCqT718zoGcu96ORYFt0NLyYP7iVWbr8FYo=";
   };
 
   pythonImportsCheck = [ "djhtml" ];
