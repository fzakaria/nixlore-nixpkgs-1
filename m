From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.websockets: 12.0 -> 13.1
Date: Tue, 01 Oct 2024 09:56:09 +0000
Message-ID: <345676.patch.484a38903cf8@nixpkgs.nixlore.dev>
In-Reply-To: <345676@nixpkgs.nixlore.dev>
References: <345676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345676/commits/484a38903cf80d610387f46111e41d4f0364418b
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aaugustin/websockets/compare/refs/tags/12.0...13.1

Changelog: https://github.com/aaugustin/websockets/blob/13.1/docs/project/changelog.rst
---
 pkgs/development/python-modules/websockets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 907024735afb..fbc88e816ce9 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "websockets";
-  version = "12.0";
+  version = "13.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "aaugustin";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-sOL3VI9Ib/PncZs5KN4dAIHOrBc7LfXqT15LO4M6qKg=";
+    hash = "sha256-Y0HDZw+H7l8+ywLLzFk66GNDCI0uWOZYypG86ozLo7c=";
   };
 
   nativeBuildInputs = [ setuptools ];
