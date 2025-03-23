From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dash: 2.18.2 -> 3.0.0
Date: Sun, 23 Mar 2025 17:41:12 +0000
Message-ID: <392456.patch.76836a0b2deb@nixpkgs.nixlore.dev>
In-Reply-To: <392456@nixpkgs.nixlore.dev>
References: <392456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392456/commits/76836a0b2deb24f2880e2df0ee3402fe7f340bb1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plotly/dash/compare/refs/tags/v2.18.2...v3.0.0

Changelog: https://github.com/plotly/dash/blob/refs/tags/v3.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/dash/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index d91ef958cf4e..fb0ac0ccbb68 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -16,6 +16,7 @@
   dash-core-components,
   dash-table,
   importlib-metadata,
+  stringcase,
   typing-extensions,
   requests,
   retrying,
@@ -36,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "dash";
-  version = "2.18.2";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "dash";
     tag = "v${version}";
-    hash = "sha256-qbvsYlf3byaT/4b+/BDvCgnaBKthL/J79y0CWh5Yid4=";
+    hash = "sha256-plGYBMwVQLBar48nv2BIH7ttfXM8Dnb3E0sPOZ2Et2M=";
   };
 
   nativeBuildInputs = [
@@ -82,6 +83,7 @@ buildPythonPackage rec {
     dash-core-components
     dash-table
     importlib-metadata
+    stringcase
     typing-extensions
     requests
     retrying
