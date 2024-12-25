From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 00:52:28 +0000
Message-ID: <368036.patch.f33b11f61d25@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036/commits/f33b11f61d254af0c637a2a316ee05326bfbb981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest 4.1.x version, it should be noted that a testing
version for 4.2 is already available.
---
 pkgs/by-name/ne/netbox_4_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
index 1f36b12dc24d..94013f919b44 100644
--- a/pkgs/by-name/ne/netbox_4_1/package.nix
+++ b/pkgs/by-name/ne/netbox_4_1/package.nix
@@ -15,7 +15,7 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.1.3";
+  version = "4.1.10";
 
   format = "other";
 
@@ -23,7 +23,7 @@ py.pkgs.buildPythonApplication rec {
     owner = "netbox-community";
     repo = "netbox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SRzkmRkniVDu6vYGa9Kd9exob/LHpGBPd+lRA/pbCFo=";
+    hash = "sha256-qKsUQeZHo3z358KXLzgQzA9bhakHaNxr4NDnGE5Nvds=";
   };
 
   patches = [
