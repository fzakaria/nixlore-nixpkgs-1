From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binary: 5.2 -> 5.3
Date: Sun, 01 Jun 2025 03:16:42 +0000
Message-ID: <412823.patch.1e11a0a0339c@nixpkgs.nixlore.dev>
In-Reply-To: <412823@nixpkgs.nixlore.dev>
References: <412823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412823/commits/1e11a0a0339c95f3e85e209f1471ef51af1107a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fizzyizzy05/binary/compare/5.2...5.3

Changelog: https://github.com/fizzyizzy05/binary/releases/tag/5.3
(cherry picked from commit 183002e34811675c4d46b98b958836351c7778b5)
---
 pkgs/by-name/bi/binary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index b1c9126cdb5b..08c365463467 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "binary";
-  version = "5.2";
+  version = "5.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "fizzyizzy05";
     repo = "binary";
     tag = version;
-    hash = "sha256-0pVQMPwy/XXJl2fHQ/gIi+e/cJY87CA9G+GPkdYFQBc=";
+    hash = "sha256-kJLEDE/jHKc/VDGa0lcm4eM7nEMam0fbEW8YJVfc7OY=";
   };
 
   strictDeps = true;
