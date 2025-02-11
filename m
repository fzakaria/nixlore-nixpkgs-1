From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] coqPackages.metacoq: 1.3.4-8.20 -> 1.3.4-9.0
Date: Tue, 11 Feb 2025 16:49:57 +0000
Message-ID: <381221.patch.e3bb76765f10@nixpkgs.nixlore.dev>
In-Reply-To: <381221@nixpkgs.nixlore.dev>
References: <381221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381221/commits/e3bb76765f10006bdb8b409485bd85da2a8f0a2f
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ElmExtraction/default.nix | 2 +-
 pkgs/development/coq-modules/metacoq/default.nix       | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
index 73b526cc0a67..cb4bc717f1d2 100644
--- a/pkgs/development/coq-modules/ElmExtraction/default.nix
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -25,7 +25,7 @@ mkCoqDerivation {
       [
         {
           cases = [
-            (range "8.17" "9.0")
+            (range "8.17" "8.20")
             (range "1.3.1" "1.3.4")
           ];
           out = "0.1.0";
diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index ba94bf8c5d1f..ea39fb8f9b38 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -49,6 +49,10 @@ let
       case = "8.20";
       out = "1.3.4-8.20";
     }
+    {
+      case = "9.0";
+      out = "1.3.4-9.0";
+    }
   ] null;
   release = {
     "1.0-beta2-8.11".sha256 = "sha256-I9YNk5Di6Udvq5/xpLSNflfjRyRH8fMnRzbo3uhpXNs=";
@@ -69,6 +73,7 @@ let
     "1.3.2-8.20".sha256 = "sha256-4J7Ly4Fc2E/I6YqvzTLntVVls5t94OUOjVMKJyyJdw8=";
     "1.3.3-8.19".sha256 = "sha256-SBTv49zQXZ+oGvIqWM53hjBKru9prFgZRv8gVgls40k=";
     "1.3.4-8.20".sha256 = "sha256-ofRP0Uo48G2LBuIy/5ZLyK+iVZXleKiwfMEBD0rX9fQ=";
+    "1.3.4-9.0".sha256 = "sha256-BiAeuwL6WvDNs+ZGzPWj59kTS69J4kjrS3XIZyzpLOQ=";
   };
   releaseRev = v: "v${v}";
 
