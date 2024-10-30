From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.image-go-nord: 1.1.0 -> 1.2.0
Date: Wed, 30 Oct 2024 22:16:38 +0000
Message-ID: <352473.patch.11769efa2ca5@nixpkgs.nixlore.dev>
In-Reply-To: <352473@nixpkgs.nixlore.dev>
References: <352473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352473/commits/11769efa2ca56ccb29bd0c306d19c79e124be10f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Schrodinger-Hat/ImageGoNord-pip/compare/refs/tags/v1.1.0...v1.2.0

Changelog: https://github.com/Schroedinger-Hat/ImageGoNord-pip/releases/tag/v1.2.0
---
 pkgs/development/python-modules/image-go-nord/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/image-go-nord/default.nix b/pkgs/development/python-modules/image-go-nord/default.nix
index aed3810f0c05..2e3b5cf39312 100644
--- a/pkgs/development/python-modules/image-go-nord/default.nix
+++ b/pkgs/development/python-modules/image-go-nord/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "image-go-nord";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = false;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Schrodinger-Hat";
     repo = "ImageGoNord-pip";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2Dnl0dcdMo4PnhHTb/5cJ7C0CvW84av4CCbrTLPqopg=";
+    hash = "sha256-rPp4QrkbDhrdpfynRUYgxpNgUNxU+3h54Ea7s/+u1kI=";
   };
 
   nativeBuildInputs = [
