From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aemet-opendata: 0.5.5 -> 0.6.3
Date: Wed, 27 Nov 2024 20:32:02 +0000
Message-ID: <359663.patch.238f0190ba7e@nixpkgs.nixlore.dev>
In-Reply-To: <359663@nixpkgs.nixlore.dev>
References: <359663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359663/commits/238f0190ba7e6caa681162e371566cfdd22e2983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.5.5...0.6.3

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.0
           https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.1
           https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.2
           https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.3
---
 pkgs/development/python-modules/aemet-opendata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index f720809863ab..6d7a66005713 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.5.5";
+  version = "0.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     rev = "refs/tags/${version}";
-    hash = "sha256-RX2FnXUALE4l5RG+L6KUBR57IlhRUSOxNc9JQMDDgvw=";
+    hash = "sha256-fGl3nHU2MlSKFWh4lkpXWad7ivMhxkIsbODcZOemYaQ=";
   };
 
   build-system = [ setuptools ];
