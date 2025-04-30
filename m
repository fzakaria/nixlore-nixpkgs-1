From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.coq-elpi: fix indentation
Date: Wed, 30 Apr 2025 12:43:50 +0000
Message-ID: <403040.patch.e47a3b55a8dc@nixpkgs.nixlore.dev>
In-Reply-To: <403040@nixpkgs.nixlore.dev>
References: <403040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403040/commits/e47a3b55a8dc19d3bf55ee58ecf79ebe2662c02e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c21233f17e0cf068daef6aacdeccf2eb32fb1623)
---
 .../coq-modules/coq-elpi/default.nix          | 120 +++---------------
 1 file changed, 20 insertions(+), 100 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index b4aa7727d6ab..eeb00f37b804 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -10,66 +10,16 @@
 let
   elpi = coq.ocamlPackages.elpi.override (
     lib.switch coq.coq-version [
-      {
-        case = "8.11";
-        out = {
-          version = "1.11.4";
-        };
-      }
-      {
-        case = "8.12";
-        out = {
-          version = "1.12.0";
-        };
-      }
-      {
-        case = "8.13";
-        out = {
-          version = "1.13.7";
-        };
-      }
-      {
-        case = "8.14";
-        out = {
-          version = "1.13.7";
-        };
-      }
-      {
-        case = "8.15";
-        out = {
-          version = "1.15.0";
-        };
-      }
-      {
-        case = "8.16";
-        out = {
-          version = "1.17.0";
-        };
-      }
-      {
-        case = "8.17";
-        out = {
-          version = "1.17.0";
-        };
-      }
-      {
-        case = "8.18";
-        out = {
-          version = "1.18.1";
-        };
-      }
-      {
-        case = "8.19";
-        out = {
-          version = "1.18.1";
-        };
-      }
-      {
-        case = "8.20";
-        out = {
-          version = "1.19.2";
-        };
-      }
+      { case = "8.11"; out = { version = "1.11.4"; }; }
+      { case = "8.12"; out = { version = "1.12.0"; }; }
+      { case = "8.13"; out = { version = "1.13.7"; }; }
+      { case = "8.14"; out = { version = "1.13.7"; }; }
+      { case = "8.15"; out = { version = "1.15.0"; }; }
+      { case = "8.16"; out = { version = "1.17.0"; }; }
+      { case = "8.17"; out = { version = "1.17.0"; }; }
+      { case = "8.18"; out = { version = "1.18.1"; }; }
+      { case = "8.19"; out = { version = "1.18.1"; }; }
+      { case = "8.20"; out = { version = "1.19.2"; }; }
     ] { }
   );
 in
@@ -79,46 +29,16 @@ in
   owner = "LPCIC";
   inherit version;
   defaultVersion = lib.switch coq.coq-version [
-    {
-      case = "8.20";
-      out = "2.2.0";
-    }
-    {
-      case = "8.19";
-      out = "2.0.1";
-    }
-    {
-      case = "8.18";
-      out = "2.0.0";
-    }
-    {
-      case = "8.17";
-      out = "1.18.0";
-    }
-    {
-      case = "8.16";
-      out = "1.15.6";
-    }
-    {
-      case = "8.15";
-      out = "1.14.0";
-    }
-    {
-      case = "8.14";
-      out = "1.11.2";
-    }
-    {
-      case = "8.13";
-      out = "1.11.1";
-    }
-    {
-      case = "8.12";
-      out = "1.8.3_8.12";
-    }
-    {
-      case = "8.11";
-      out = "1.6.3_8.11";
-    }
+    { case = "8.20"; out = "2.2.0"; }
+    { case = "8.19"; out = "2.0.1"; }
+    { case = "8.18"; out = "2.0.0"; }
+    { case = "8.17"; out = "1.18.0"; }
+    { case = "8.16"; out = "1.15.6"; }
+    { case = "8.15"; out = "1.14.0"; }
+    { case = "8.14"; out = "1.11.2"; }
+    { case = "8.13"; out = "1.11.1"; }
+    { case = "8.12"; out = "1.8.3_8.12"; }
+    { case = "8.11"; out = "1.6.3_8.11"; }
   ] null;
   release."2.2.0".sha256 = "sha256-rADEoqTXM7/TyYkUKsmCFfj6fjpWdnZEOK++5oLfC/I=";
   release."2.0.1".sha256 = "sha256-cuoPsEJ+JRLVc9Golt2rJj4P7lKltTrrmQijjoViooc=";
