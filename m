From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartridges: 2.11 -> 2.11.1
Date: Fri, 07 Mar 2025 11:32:05 +0000
Message-ID: <387882.patch.a085274d57fe@nixpkgs.nixlore.dev>
In-Reply-To: <387882@nixpkgs.nixlore.dev>
References: <387882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387882/commits/a085274d57fe47aa1729c42a6bdc24fc5801a36f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kra-mo/cartridges/compare/v2.11...v2.11.1

Changelog: https://github.com/kra-mo/cartridges/releases/tag/v2.11.1
(cherry picked from commit c24d10244d7ac8cd1b808525c3776eee43cbfce7)
---
 pkgs/by-name/ca/cartridges/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 0d9e8adcc676..5ff95c508d34 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cartridges";
-  version = "2.11";
+  version = "2.11.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "kra-mo";
     repo = "cartridges";
     tag = "v${version}";
-    hash = "sha256-6v/R83eYq993epcAkcf9jyNakKuGmSsGXrQYQMro6nI=";
+    hash = "sha256-2w7qHTEaRnVDRa0e39Dg9H7pjhgM2UATe8pGYncYILE=";
   };
 
   strictDeps = true;
