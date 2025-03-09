From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox_4_2: 4.2.3 -> 4.2.5
Date: Sun, 09 Mar 2025 19:51:09 +0000
Message-ID: <388515.patch.d5c62903f846@nixpkgs.nixlore.dev>
In-Reply-To: <388515@nixpkgs.nixlore.dev>
References: <388515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388515/commits/d5c62903f846c0f81a269cd6bc0bf8f8cb932103
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refer to https://github.com/netbox-community/netbox/releases/tag/v4.2.5
for full release notes
---
 pkgs/by-name/ne/netbox_4_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_2/package.nix b/pkgs/by-name/ne/netbox_4_2/package.nix
index b043bfd1b26f..407bee5e4899 100644
--- a/pkgs/by-name/ne/netbox_4_2/package.nix
+++ b/pkgs/by-name/ne/netbox_4_2/package.nix
@@ -14,7 +14,7 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.2.3";
+  version = "4.2.5";
 
   format = "other";
 
@@ -22,7 +22,7 @@ py.pkgs.buildPythonApplication rec {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-vdH/R88Vtu+xRLjETK0h+E4WoYRoseP0r+wROi8nMcM=";
+    hash = "sha256-2TwdaR3LqDgFoaFu81HLK+qnBVEEjAlQLcrYalJMgG0=";
   };
 
   patches = [
