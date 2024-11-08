From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.influxdb-client: 1.49.0 -> 1.50.0
Date: Fri, 08 Nov 2024 22:41:02 +0000
Message-ID: <354622.patch.5c8b21beda3f@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/5c8b21beda3f67bcde5c55de131502a9c3f27c11
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/influxdata/influxdb-client-python/compare/v1.49.0...v1.50.0

Changelog: https://github.com/influxdata/influxdb-client-python/blob/v1.50.0/CHANGELOG.md
---
 pkgs/development/python-modules/influxdb-client/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/influxdb-client/default.nix b/pkgs/development/python-modules/influxdb-client/default.nix
index ba0c5e43bc62..40eb8a11e7ee 100644
--- a/pkgs/development/python-modules/influxdb-client/default.nix
+++ b/pkgs/development/python-modules/influxdb-client/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "influxdb-client";
-  version = "1.49.0";
+  version = "1.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb-client-python";
     tag = "v${version}";
-    hash = "sha256-lu3we/KXwP3oC9bfv6gzbwacOVLGSuPBf9giwmsHXgI=";
+    hash = "sha256-39ioVlTgvICHArTNhfXZQ+WrUda2B5LxLtMwXWp6krU=";
   };
 
   build-system = [ setuptools ];
@@ -32,7 +32,6 @@ buildPythonPackage rec {
     certifi
     python-dateutil
     reactivex
-    setuptools
     urllib3
   ];
 
