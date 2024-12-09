From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.albumentations: 1.4.20 -> 1.4.22
Date: Mon, 09 Dec 2024 02:41:36 +0000
Message-ID: <363443.patch.6bdff18e166e@nixpkgs.nixlore.dev>
In-Reply-To: <363443@nixpkgs.nixlore.dev>
References: <363443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363443/commits/6bdff18e166e60169359133c3e1074505c6dc81f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/albumentations-team/albumentations/compare/refs/tags/1.4.20...1.4.22

Changelog: https://github.com/albumentations-team/albumentations/releases/tag/1.4.21
           https://github.com/albumentations-team/albumentations/releases/tag/1.4.22
---
 pkgs/development/python-modules/albumentations/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 327bde178777..2d9ed2df4e38 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -31,16 +31,16 @@
 
 buildPythonPackage rec {
   pname = "albumentations";
-  version = "1.4.20";
+  version = "1.4.22";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "albumentations-team";
     repo = "albumentations";
     rev = "refs/tags/${version}";
-    hash = "sha256-lyYbkO2J3kpZGk8Q3FYfRiQh+BdolCfeEcjlI3W/rIw=";
+    hash = "sha256-kRf8LhRWtzGnhPrQo5aT/4a2sNQCdwAmFFzwcE0QnxM=";
   };
 
   patches = [
