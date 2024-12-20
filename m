From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbox: 4.1.3 -> 4.1.9
Date: Fri, 20 Dec 2024 10:15:55 +0000
Message-ID: <366765.patch.b5399be7110f@nixpkgs.nixlore.dev>
In-Reply-To: <366765@nixpkgs.nixlore.dev>
References: <366765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366765/commits/b5399be7110f73f5f01e4b618222d6f455de049e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/pull/359270
---
 pkgs/by-name/ne/netbox_4_1/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
index 1f36b12dc24d..83a893528c3f 100644
--- a/pkgs/by-name/ne/netbox_4_1/package.nix
+++ b/pkgs/by-name/ne/netbox_4_1/package.nix
@@ -15,7 +15,7 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.1.3";
+  version = "4.1.9";
 
   format = "other";
 
@@ -23,15 +23,11 @@ py.pkgs.buildPythonApplication rec {
     owner = "netbox-community";
     repo = "netbox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SRzkmRkniVDu6vYGa9Kd9exob/LHpGBPd+lRA/pbCFo=";
+    hash = "sha256-eq8bG3xKo1d+TU09JySfLqEnCbuR4P3W7PhJ6jJRLJ4=";
   };
 
   patches = [
     ./custom-static-root.patch
-    (fetchpatch {
-      url = "https://github.com/netbox-community/netbox/pull/17620.patch";
-      hash = "sha256-zN2zke4qlNJUbxI8mSV+zGmEv0Qtd0zSCbCXWyE1L2k=";
-    })
   ];
 
   propagatedBuildInputs =
