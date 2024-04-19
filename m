From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Package.pyowm: add missing dependency setuptools
Date: Fri, 19 Apr 2024 09:22:32 +0000
Message-ID: <305275.patch.364aa17311e9@nixpkgs.nixlore.dev>
In-Reply-To: <305275@nixpkgs.nixlore.dev>
References: <305275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305275/commits/364aa17311e9d003fe91f630f6d382bf4c7ed2dc
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyowm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyowm/default.nix b/pkgs/development/python-modules/pyowm/default.nix
index d95cda12d600..41d661e98c02 100644
--- a/pkgs/development/python-modules/pyowm/default.nix
+++ b/pkgs/development/python-modules/pyowm/default.nix
@@ -5,6 +5,7 @@
 , pysocks
 , pythonOlder
 , requests
+, setuptools
 , pytestCheckHook
 , pythonRelaxDepsHook
 }:
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     geojson
     pysocks
     requests
+    setuptools
   ];
 
   nativeCheckInputs = [
