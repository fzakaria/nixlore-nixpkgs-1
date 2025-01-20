From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-overseerr: 0.5.0 -> 0.6.0
Date: Mon, 20 Jan 2025 23:01:35 +0000
Message-ID: <375402.patch.a2ebcb81a95d@nixpkgs.nixlore.dev>
In-Reply-To: <375402@nixpkgs.nixlore.dev>
References: <375402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375402/commits/a2ebcb81a95d49189a53d020cb8ed251a9c98838
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-overseerr/compare/refs/tags/v0.5.0...v0.6.0

Changelog: https://github.com/joostlek/python-overseerr/releases/tag/v0.6.0
---
 pkgs/development/python-modules/python-overseerr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-overseerr/default.nix b/pkgs/development/python-modules/python-overseerr/default.nix
index 536657e8cbcf..c9e9a109a977 100644
--- a/pkgs/development/python-modules/python-overseerr/default.nix
+++ b/pkgs/development/python-modules/python-overseerr/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "python-overseerr";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-overseerr";
     tag = "v${version}";
-    hash = "sha256-MdJISHU/YbmQReT/Sf29jERUkuFASNCq4NQnk/BKK70=";
+    hash = "sha256-XkuHy8gF8z5t1AcdVdBYWHBgOpAM9jpO41IM7DB3Wt0=";
   };
 
   build-system = [ poetry-core ];
