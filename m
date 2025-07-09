From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colorful: 0.5.6 -> 0.5.7
Date: Wed, 09 Jul 2025 12:53:09 +0000
Message-ID: <423773.patch.aa79b5136cfc@nixpkgs.nixlore.dev>
In-Reply-To: <423773@nixpkgs.nixlore.dev>
References: <423773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423773/commits/aa79b5136cfc94ce23888de666eb1719efe26077
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorful/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
index 491defd0139a..41b7b6f3e0a7 100644
--- a/pkgs/development/python-modules/colorful/default.nix
+++ b/pkgs/development/python-modules/colorful/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "colorful";
-  version = "0.5.6";
+  version = "0.5.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "timofurrer";
     repo = "colorful";
     tag = "v${version}";
-    hash = "sha256-8rHJIsHiyfjmjlGiEyrzvEwKgi1kP4Njm731mlFDMIU=";
+    hash = "sha256-iJ63Txn8wbZFlBrplTiHfkMfrCZfXxqlPRQgaMrwHCo=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for terminal string styling";
     homepage = "https://github.com/timofurrer/colorful";
-    changelog = "https://github.com/timofurrer/colorful/releases/tag/v${version}";
+    changelog = "https://github.com/timofurrer/colorful/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ kalbasit ];
   };
