From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosqlite: 0.20.0 -> 0.21.0
Date: Sat, 08 Feb 2025 12:21:09 +0000
Message-ID: <380339.patch.01e7df72b15a@nixpkgs.nixlore.dev>
In-Reply-To: <380339@nixpkgs.nixlore.dev>
References: <380339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380339/commits/01e7df72b15a6c1620b4ee30edaf025d99bdaede
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/omnilib/aiosqlite/compare/refs/tags/v0.20.0...v0.21.0

Changelog: https://github.com/omnilib/aiosqlite/blob/v0.21.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiosqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosqlite/default.nix b/pkgs/development/python-modules/aiosqlite/default.nix
index e96151d4df66..e35ca82cfc22 100644
--- a/pkgs/development/python-modules/aiosqlite/default.nix
+++ b/pkgs/development/python-modules/aiosqlite/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aiosqlite";
-  version = "0.20.0";
+  version = "0.21.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "omnilib";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-JQ9iNxK7FvBhPyr825d+8P5ZYFztDIX3gOwp4FPfyU4=";
+    hash = "sha256-3l/uR97WuLlkAEdogL9iYoXp89bsAcpH6XEtMELsX9o=";
   };
 
   nativeBuildInputs = [ flit-core ];
