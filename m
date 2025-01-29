From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.metacoq:_1.3.2_=E2=86=92_1.3.4?=
Date: Wed, 29 Jan 2025 11:19:52 +0000
Message-ID: <377732.patch.8fabf6eae6b2@nixpkgs.nixlore.dev>
In-Reply-To: <377732@nixpkgs.nixlore.dev>
References: <377732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377732/commits/8fabf6eae6b26123b30446a03aaaf98c06cdce7f
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ElmExtraction/default.nix  | 2 +-
 pkgs/development/coq-modules/RustExtraction/default.nix | 2 +-
 pkgs/development/coq-modules/metacoq/default.nix        | 6 ++++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
index cfba9df2a660..73b526cc0a67 100644
--- a/pkgs/development/coq-modules/ElmExtraction/default.nix
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
         {
           cases = [
             (range "8.17" "9.0")
-            (range "1.3.1" "1.3.2")
+            (range "1.3.1" "1.3.4")
           ];
           out = "0.1.0";
         }
diff --git a/pkgs/development/coq-modules/RustExtraction/default.nix b/pkgs/development/coq-modules/RustExtraction/default.nix
index 4aaa96e77f85..d9a51b0eefa9 100644
--- a/pkgs/development/coq-modules/RustExtraction/default.nix
+++ b/pkgs/development/coq-modules/RustExtraction/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
         {
           cases = [
             (range "8.17" "8.19")
-            (range "1.3.1" "1.3.2")
+            (range "1.3.1" "1.3.3")
           ];
           out = "0.1.0";
         }
diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 15c83514cce2..ba94bf8c5d1f 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -43,11 +43,11 @@ let
     }
     {
       case = "8.19";
-      out = "1.3.2-8.19";
+      out = "1.3.3-8.19";
     }
     {
       case = "8.20";
-      out = "1.3.2-8.20";
+      out = "1.3.4-8.20";
     }
   ] null;
   release = {
@@ -67,6 +67,8 @@ let
     "1.3.1-8.19".sha256 = "sha256-fZED/Uel1jt5XF83dR6HfyhSkfBdLkET8C/ArDgsm64=";
     "1.3.2-8.19".sha256 = "sha256-e5Pm1AhaQrO6JoZylSXYWmeXY033QflQuCBZhxGH8MA=";
     "1.3.2-8.20".sha256 = "sha256-4J7Ly4Fc2E/I6YqvzTLntVVls5t94OUOjVMKJyyJdw8=";
+    "1.3.3-8.19".sha256 = "sha256-SBTv49zQXZ+oGvIqWM53hjBKru9prFgZRv8gVgls40k=";
+    "1.3.4-8.20".sha256 = "sha256-ofRP0Uo48G2LBuIy/5ZLyK+iVZXleKiwfMEBD0rX9fQ=";
   };
   releaseRev = v: "v${v}";
 
