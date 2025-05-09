From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memray: 1.17.1 -> 1.17.2
Date: Fri, 09 May 2025 13:04:59 +0000
Message-ID: <405567.patch.ae7bf824bb01@nixpkgs.nixlore.dev>
In-Reply-To: <405567@nixpkgs.nixlore.dev>
References: <405567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405567/commits/ae7bf824bb0177e2f92862bb021488595c3fe480
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bloomberg/memray/compare/refs/tags/v1.17.1...refs/tags/v1.17.2

Changelog: https://github.com/bloomberg/memray/releases/tag/v1.17.2
---
 pkgs/by-name/me/memray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
index cec89938e5e4..c97d0a233013 100644
--- a/pkgs/by-name/me/memray/package.nix
+++ b/pkgs/by-name/me/memray/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "memray";
-  version = "1.17.1";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     tag = "v${version}";
-    hash = "sha256-2gFnVILOqjsBY7dmtoN+1BLInPj0wW8u9jOs2ExmIZM=";
+    hash = "sha256-n000m2jIJJFZFTjfECS3gFrO6xHauZW46xe1tDqI6Lg=";
   };
 
   build-system = with python3Packages; [
