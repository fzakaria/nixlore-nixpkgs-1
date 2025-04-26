From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstwriter: 0.2 -> 0.3
Date: Sat, 26 Apr 2025 09:09:14 +0000
Message-ID: <401976.patch.6b048ea91f12@nixpkgs.nixlore.dev>
In-Reply-To: <401976@nixpkgs.nixlore.dev>
References: <401976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401976/commits/6b048ea91f12a399fa4f69da27a095e0d35fb44e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bzero/typstwriter/compare/V0.2...V0.3

Changelog: https://github.com/Bzero/typstwriter/releases/tag/V0.3
---
 pkgs/by-name/ty/typstwriter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typstwriter/package.nix b/pkgs/by-name/ty/typstwriter/package.nix
index 0eaecd73880e..16ad4e47970e 100644
--- a/pkgs/by-name/ty/typstwriter/package.nix
+++ b/pkgs/by-name/ty/typstwriter/package.nix
@@ -6,23 +6,23 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "typstwriter";
-  version = "0.2";
+  version = "0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bzero";
     repo = "typstwriter";
-    rev = "V${version}";
-    hash = "sha256-LhK1e6q7nmk13ZW55/1uEKhg7stQLIs+2bdFJDc24bg=";
+    tag = "V${version}";
+    hash = "sha256-0tCl/dMSWmUWZEVystb6BIYTwW7b6PH4LyERK4mi/LQ=";
   };
 
   build-system = [ python3.pkgs.flit-core ];
 
   dependencies = with python3.pkgs; [
+    platformdirs
     pygments
     pyside6
     qtpy
-    send2trash
     superqt
   ];
 
