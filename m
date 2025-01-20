From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.milc: 1.8.0 -> 1.9.1
Date: Mon, 20 Jan 2025 22:04:21 +0000
Message-ID: <375387.patch.9a05755c94af@nixpkgs.nixlore.dev>
In-Reply-To: <375387@nixpkgs.nixlore.dev>
References: <375387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375387/commits/9a05755c94afd3eac5dc637b60c86680745e174c
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/milc/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
index 4aaba74782ea..fa5f386a7fd6 100644
--- a/pkgs/development/python-modules/milc/default.nix
+++ b/pkgs/development/python-modules/milc/default.nix
@@ -2,35 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  appdirs,
   argcomplete,
   colorama,
   halo,
+  platformdirs,
   spinners,
   types-colorama,
+  typing-extensions,
   nose2,
   semver,
 }:
 
 buildPythonPackage rec {
   pname = "milc";
-  version = "1.8.0";
+  version = "1.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "clueboard";
     repo = "milc";
     rev = version;
-    hash = "sha256-DUA79R/pf/arG4diJKaJTSLNdB4E0XnS4NULlqP4h/M=";
+    hash = "sha256-byj2mcDxLl7rZEFjAt/g1kHllnVxiTIQaTMG24GeSVc=";
   };
 
   propagatedBuildInputs = [
-    appdirs
     argcomplete
     colorama
     halo
+    platformdirs
     spinners
     types-colorama
+    typing-extensions
   ];
 
   nativeCheckInputs = [
