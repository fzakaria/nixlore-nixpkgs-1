From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coqPackages.hierarchy-builder: 1.8.1 -> 1.9.1
Date: Fri, 02 May 2025 18:36:32 +0000
Message-ID: <403709.patch.c66f01e8291d@nixpkgs.nixlore.dev>
In-Reply-To: <403709@nixpkgs.nixlore.dev>
References: <403709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403709/commits/c66f01e8291d85959e725a8cdacb0cfc451dafb9
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-elpi/default.nix          | 4 ++--
 pkgs/development/coq-modules/hierarchy-builder/default.nix | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 8f345856c891..3fc2225e157a 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -53,7 +53,7 @@ let
         }
         {
           case = "8.20";
-          out = "1.19.2";
+          out = "2.0.7";
         }
         {
           case = "9.0";
@@ -76,7 +76,7 @@ let
       }
       {
         case = "8.20";
-        out = "2.2.0";
+        out = "2.5.0";
       }
       {
         case = "8.19";
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index 49029b68d76a..3bd52d63accb 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -16,8 +16,8 @@ let
       with lib.versions;
       lib.switch coq.coq-version [
         {
-          case = range "9.0" "9.0";
-          out = "1.8.1";
+          case = range "8.20" "9.0";
+          out = "1.9.1";
         }
         {
           case = range "8.19" "8.20";
@@ -52,6 +52,7 @@ let
           out = "0.10.0";
         }
       ] null;
+    release."1.9.1".sha256 = "sha256-AiS0ezMyfIYlXnuNsVLz1GlKQZzJX+ilkrKkbo0GrF0=";
     release."1.8.1".sha256 = "sha256-Z0WAHDyycqgL+Le/zNfEAoLWzFb7WIL+3G3vEBExlb4=";
     release."1.8.0".sha256 = "sha256-4s/4ZZKj5tiTtSHGIM8Op/Pak4Vp52WVOpd4l9m19fY=";
     release."1.7.1".sha256 = "sha256-MCmOzMh/SBTFAoPbbIQ7aqd3hMcSMpAKpiZI7dbRaGs=";
