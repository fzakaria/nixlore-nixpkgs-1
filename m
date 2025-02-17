From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartridges: 2.11 -> 2.11.1
Date: Mon, 17 Feb 2025 21:17:28 +0000
Message-ID: <382939.patch.c24d10244d7a@nixpkgs.nixlore.dev>
In-Reply-To: <382939@nixpkgs.nixlore.dev>
References: <382939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382939/commits/c24d10244d7ac8cd1b808525c3776eee43cbfce7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kra-mo/cartridges/compare/v2.11...v2.11.1

Changelog: https://github.com/kra-mo/cartridges/releases/tag/v2.11.1
---
 pkgs/by-name/ca/cartridges/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 3edfca864c12..1d1c3bd18885 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -19,14 +19,14 @@
 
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
