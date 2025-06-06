From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-control: 6.11.6 -> 6.11.9
Date: Fri, 06 Jun 2025 13:43:43 +0000
Message-ID: <414523.patch.ed48e1b62d82@nixpkgs.nixlore.dev>
In-Reply-To: <414523@nixpkgs.nixlore.dev>
References: <414523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414523/commits/ed48e1b62d820904dd6535366e710d82b16ddfe4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f73416197932d294bc87452719a2a046589e4c21)
---
 pkgs/by-name/be/better-control/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
index eb42e699351f..f56c7ec724e2 100644
--- a/pkgs/by-name/be/better-control/package.nix
+++ b/pkgs/by-name/be/better-control/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "better-control";
-  version = "6.11.6";
+  version = "6.11.9";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "quantumvoid0";
     repo = "better-control";
     tag = "v${version}";
-    hash = "sha256-+2hY+o+GPyJHXpQFVW8BOUEiIBGQ1hItOVpA/AVas2Q=";
+    hash = "sha256-74ZcHiQLIYzPnk25NAJzxsdVMYs2fiPDOJHUTLY4LuE=";
   };
 
   build-system = with python3Packages; [
