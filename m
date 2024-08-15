From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libapparmor: 4.0.1 -> 4.0.3
Date: Thu, 15 Aug 2024 20:46:13 +0000
Message-ID: <334954.patch.713b2d9ed993@nixpkgs.nixlore.dev>
In-Reply-To: <334954@nixpkgs.nixlore.dev>
References: <334954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334954/commits/713b2d9ed9937e71f8020ebdc230e13de08560e7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/apparmor/apparmor/-/compare/v4.0.1...v4.0.3?from_project_id=4484878&straight=false
---
 pkgs/os-specific/linux/apparmor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index f70ba4c7aad1..7399502a62ed 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  apparmor-version = "4.0.1";
+  apparmor-version = "4.0.3";
 
   apparmor-meta = component: with lib; {
     homepage = "https://apparmor.net/";
@@ -37,7 +37,7 @@ let
     owner = "apparmor";
     repo = "apparmor";
     rev = "v${apparmor-version}";
-    hash = "sha256-0S/P62wi3/aPATvJL6afu+SebjoSHsTMu/WV9m7E1OE=";
+    hash = "sha256-6RMttvlXepxUyqdZeDujjVGOwuXl/nXnjii4sA/ppc4=";
   };
 
   aa-teardown = writeShellScript "aa-teardown" ''
