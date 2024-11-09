From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.objprint: 0.2.3 -> 0.3.0
Date: Sat, 09 Nov 2024 06:36:47 +0000
Message-ID: <354693.patch.5abc7f27a20e@nixpkgs.nixlore.dev>
In-Reply-To: <354693@nixpkgs.nixlore.dev>
References: <354693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354693/commits/5abc7f27a20ef7318f0a36d189c0bf78cad70020
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/objprint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
index 23460fe5ffc9..a8e2bce97a53 100644
--- a/pkgs/development/python-modules/objprint/default.nix
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "objprint";
-  version = "0.2.3";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gaogaotiantian";
     repo = "objprint";
-    rev = version;
-    hash = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+OS034bikrKy4F27b6ic97fHTW6rSMxQ0dx4caF6cUM=";
   };
 
   build-system = [
