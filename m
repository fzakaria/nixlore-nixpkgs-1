From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] netbox_4_1: 4.1.7 -> 4.1.11
Date: Wed, 30 Apr 2025 22:08:43 +0000
Message-ID: <403162.patch.8c88e0264bf8@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/8c88e0264bf8860dd6d816637ae6d3d9577c5e23
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/netbox-community/netbox/releases/tag/v4.1.8
- https://github.com/netbox-community/netbox/releases/tag/v4.1.9
- https://github.com/netbox-community/netbox/releases/tag/v4.1.10
- https://github.com/netbox-community/netbox/releases/tag/v4.1.11
Full changelog: https://github.com/netbox-community/netbox/compare/v4.1.7...v4.1.11

(cherry picked from commit c4692bcda1d9d550b14cfd6e4b76af759c6a4f72)
---
 pkgs/by-name/ne/netbox_4_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
index e0b1d7b15897..9716ec8976e2 100644
--- a/pkgs/by-name/ne/netbox_4_1/package.nix
+++ b/pkgs/by-name/ne/netbox_4_1/package.nix
@@ -15,7 +15,7 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.1.7";
+  version = "4.1.11";
 
   format = "other";
 
@@ -23,7 +23,7 @@ py.pkgs.buildPythonApplication rec {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-0AyIXSiNsAHELM8Ry/bcm7sd7K+ApeoEguiEm8ecAU0=";
+    hash = "sha256-Nd8HWXn7v0llmg934KGtS5+Tj2RvBhJDuXEvB2Pg3nQ=";
   };
 
   patches = [
