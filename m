From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyfronius: 0.7.6 -> 0.7.7
Date: Sat, 08 Mar 2025 00:40:46 +0000
Message-ID: <388095.patch.acfcbc99e5bd@nixpkgs.nixlore.dev>
In-Reply-To: <388095@nixpkgs.nixlore.dev>
References: <388095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388095/commits/acfcbc99e5bd5917dd239a9a977eb25a5542d0d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nielstron/pyfronius/compare/refs/tags/0.7.6...0.7.7

Changelog: https://github.com/nielstron/pyfronius/releases/tag/0.7.7
---
 pkgs/development/python-modules/pyfronius/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfronius/default.nix b/pkgs/development/python-modules/pyfronius/default.nix
index bd19730b8078..6787251c8b8e 100644
--- a/pkgs/development/python-modules/pyfronius/default.nix
+++ b/pkgs/development/python-modules/pyfronius/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyfronius";
-  version = "0.7.6";
+  version = "0.7.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "nielstron";
     repo = "pyfronius";
     tag = version;
-    hash = "sha256-zyRcMueKZbk2QWhF3d500NUpvljikO8fsDnePy6Tq90=";
+    hash = "sha256-ewU1NubcL9LAWIH3fO/joHJKb7mAw+4u+BWGcq3GAnQ=";
   };
 
   build-system = [ setuptools ];
