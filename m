From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: 0.13.0 -> 0.14.1
Date: Sun, 09 Feb 2025 03:54:12 +0000
Message-ID: <380531.patch.1cd81f36bec8@nixpkgs.nixlore.dev>
In-Reply-To: <380531@nixpkgs.nixlore.dev>
References: <380531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380531/commits/1cd81f36bec8e9dced20d0686a40bd0414b2bcc5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garble/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/garble/package.nix b/pkgs/by-name/ga/garble/package.nix
index 4a1c2e93fced..43a891e9bee1 100644
--- a/pkgs/by-name/ga/garble/package.nix
+++ b/pkgs/by-name/ga/garble/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  diffoscope,
   git,
   versionCheckHook,
   replaceVars,
@@ -12,13 +11,13 @@
 
 buildGoModule rec {
   pname = "garble";
-  version = "0.13.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "burrowers";
     repo = "garble";
     tag = "v${version}";
-    hash = "sha256-FtI5lAeqjRPN47iC46bcEsRLQb7mItw4svsnLkRpNxY=";
+    hash = "sha256-zS/K2kOpWhJmr0NuWSjEjNXV8ILt81yLIQWSPDuMwt8=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -38,11 +37,10 @@ buildGoModule rec {
     "TestScript/gogarble"
   ];
 
-  vendorHash = "sha256-mSdajYiMEg2ik0ocfmHK+XddEss1qLu6rDwzjocaaW0=";
+  vendorHash = "sha256-xxG1aQrALVuJ7oVn+Z+sH655eFQ7rcYFmymGCUZD1uU=";
 
   # Used for some of the tests.
   nativeCheckInputs = [
-    diffoscope
     git
     versionCheckHook
   ];
