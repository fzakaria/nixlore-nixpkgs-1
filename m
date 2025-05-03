From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlframe: 3.31.2 -> 3.31.3
Date: Sat, 03 May 2025 11:29:38 +0000
Message-ID: <403895.patch.c14bdb2352f0@nixpkgs.nixlore.dev>
In-Reply-To: <403895@nixpkgs.nixlore.dev>
References: <403895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403895/commits/c14bdb2352f01e83bd868a9630e6846ab28c5be8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eakmanrq/sqlframe/compare/refs/tags/v3.31.2...refs/tags/v3.31.3

Changelog: https://github.com/eakmanrq/sqlframe/releases/tag/v3.31.3
---
 pkgs/development/python-modules/sqlframe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlframe/default.nix b/pkgs/development/python-modules/sqlframe/default.nix
index b09674bbe8ac..84885a2767cc 100644
--- a/pkgs/development/python-modules/sqlframe/default.nix
+++ b/pkgs/development/python-modules/sqlframe/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "sqlframe";
-  version = "3.31.2";
+  version = "3.31.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eakmanrq";
     repo = "sqlframe";
     tag = "v${version}";
-    hash = "sha256-X7KZSbq9KKUE4lXZIHj++koJmjWYI1sMhA6LfClr9pU=";
+    hash = "sha256-x9ILbtl71Xp4p5OWQ/goays5W6uE17FCes7ZVfWZBwY=";
   };
 
   build-system = [
