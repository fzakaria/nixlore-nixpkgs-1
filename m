From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blackjax: 1.2.3 -> 1.2.4
Date: Tue, 01 Oct 2024 06:48:26 +0000
Message-ID: <345654.patch.89497ae7ac82@nixpkgs.nixlore.dev>
In-Reply-To: <345654@nixpkgs.nixlore.dev>
References: <345654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345654/commits/89497ae7ac823fb56ce53ea46285000ed86fb905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blackjax-devs/blackjax/compare/refs/tags/1.2.3...1.2.4

Changelog: https://github.com/blackjax-devs/blackjax/releases/tag/1.2.4
---
 pkgs/development/python-modules/blackjax/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index b58c73367655..7fd97a4c2707 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -24,16 +23,14 @@
 
 buildPythonPackage rec {
   pname = "blackjax";
-  version = "1.2.3";
+  version = "1.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "blackjax-devs";
     repo = "blackjax";
     rev = "refs/tags/${version}";
-    hash = "sha256-f1piE79TLVLtIe9/DaLhXss/ifhU719nEylyl70SVJc=";
+    hash = "sha256-qaQBbRAKExRHr4Uhm5/Q1Ydon6ePsjG2PWbwSdR9QZM=";
   };
 
   build-system = [ setuptools-scm ];
