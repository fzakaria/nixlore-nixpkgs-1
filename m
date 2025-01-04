From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: 1.7.0 -> 1.9.0
Date: Sat, 04 Jan 2025 10:52:41 +0000
Message-ID: <370820.patch.8f1da4b3ae92@nixpkgs.nixlore.dev>
In-Reply-To: <370820@nixpkgs.nixlore.dev>
References: <370820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370820/commits/8f1da4b3ae926634a7e98ae1d09596f2dd6b4312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nix-update/compare/refs/tags/1.7.0...1.9.0

Changelog: https://github.com/Mic92/nix-update/releases/tag/1.9.0
---
 pkgs/by-name/ni/nix-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index fb17ef753981..cba250a2114b 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -11,14 +11,14 @@
 let
   self = python3Packages.buildPythonApplication {
     pname = "nix-update";
-    version = "1.7.0";
+    version = "1.9.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "Mic92";
       repo = "nix-update";
       tag = self.version;
-      hash = "sha256-5KhS3RxeVDHKjsxT3hHtl0hHcwlSHl2fYFYLonobpLg=";
+      hash = "sha256-I9p2CLvzu9DMUCQynQAYski6kwo/NZHdIxCXLpgzOac=";
     };
 
     build-system = [ python3Packages.setuptools ];
@@ -47,8 +47,8 @@ let
     };
 
     meta = {
-      homepage = "https://github.com/Mic92/nix-update/";
       description = "Swiss-knife for updating nix packages";
+      homepage = "https://github.com/Mic92/nix-update/";
       changelog = "https://github.com/Mic92/nix-update/releases/tag/${self.version}";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
