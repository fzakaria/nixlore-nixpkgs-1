From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ice-bar: 0.11.11 -> 0.11.12
Date: Wed, 30 Oct 2024 14:11:07 +0000
Message-ID: <352384.patch.c91d3b94991d@nixpkgs.nixlore.dev>
In-Reply-To: <352384@nixpkgs.nixlore.dev>
References: <352384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352384/commits/c91d3b94991d50a2f813d1b2575c9a0df0a8e72d
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jordanbaird/Ice/releases/tag/0.11.12
Diff: https://github.com/jordanbaird/Ice/compare/0.11.11...0.11.12
---
 pkgs/by-name/ic/ice-bar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/ice-bar/package.nix b/pkgs/by-name/ic/ice-bar/package.nix
index 0a8c9fd3b041..df204a7092d3 100644
--- a/pkgs/by-name/ic/ice-bar/package.nix
+++ b/pkgs/by-name/ic/ice-bar/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ice-bar";
-  version = "0.11.11";
+  version = "0.11.12";
 
   src = fetchurl {
     url = "https://github.com/jordanbaird/Ice/releases/download/${finalAttrs.version}/Ice.zip";
-    hash = "sha256-Iepf+mFN7ym7aZu3xnJVJoQNDZmSFvt15QTGdXtvScs=";
+    hash = "sha256-13DoFZdWbdLSNj/rNQ+AjHqS42PflcUeSBQOsw5FLMk=";
   };
 
   sourceRoot = ".";
