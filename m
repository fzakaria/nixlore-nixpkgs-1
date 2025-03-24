From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartridges: 2.11.1 -> 2.12.1
Date: Mon, 24 Mar 2025 21:07:00 +0000
Message-ID: <392864.patch.a7b42a9b3f82@nixpkgs.nixlore.dev>
In-Reply-To: <392864@nixpkgs.nixlore.dev>
References: <392864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392864/commits/a7b42a9b3f82020da774fbffbbe5634bde1cdbaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kra-mo/cartridges/compare/v2.11.1...v2.12.1

Changelog: https://github.com/kra-mo/cartridges/releases/tag/v2.12.1
(cherry picked from commit 251a7fe8cc6027105fb01194e1e9f4b6367e6afd)
---
 pkgs/by-name/ca/cartridges/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 5ff95c508d34..2844c7aeeb0a 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cartridges";
-  version = "2.11.1";
+  version = "2.12.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "kra-mo";
     repo = "cartridges";
     tag = "v${version}";
-    hash = "sha256-2w7qHTEaRnVDRa0e39Dg9H7pjhgM2UATe8pGYncYILE=";
+    hash = "sha256-pGEh9ugDWjaAjVL8mFUVqU+WFwcpRcstc11ikDxhihI=";
   };
 
   strictDeps = true;
