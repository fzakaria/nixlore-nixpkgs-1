From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: 8.14 -> 8.15
Date: Sun, 01 Dec 2024 13:39:19 +0000
Message-ID: <360765.patch.884abd169f71@nixpkgs.nixlore.dev>
In-Reply-To: <360765@nixpkgs.nixlore.dev>
References: <360765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360765/commits/884abd169f71355cf62b0f2609775fde49da65dd
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 4 ++--
 pkgs/development/interpreters/racket/minimal.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 4a16416374ff..c3a2221089d0 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -65,7 +65,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "racket";
-  version = "8.14"; # always change at once with ./minimal.nix
+  version = "8.15"; # always change at once with ./minimal.nix
 
   src =
     (lib.makeOverridable (
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     ))
       {
         name = "${pname}-${version}";
-        hash = "sha256-qrjMDbM27S04KAPHCK1VqV/FKkQ2yRL2FvfEnUhFriw=";
+        hash = "sha256-YCuEhFna8bIiKkapCU6Fri0o5IAGchmVf6Rq+EAOEjM=";
       };
 
   FONTCONFIG_FILE = fontsConf;
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 3314f6d02a64..8cdf41b728ed 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -5,7 +5,7 @@ racket.overrideAttrs (oldAttrs: rec {
   version = oldAttrs.version;
   src = oldAttrs.src.override {
     name = "${pname}-${version}";
-    hash = "sha256-/BhnyIw4QQ2aMKW8FDJlsalSW3pTLqP74CXJ15td5so=";
+    hash = "sha256-GsEyxWvFIxIEn6TwhJI39mcT6OCnq2xHgFBGM+6PHcM=";
   };
 
   meta = oldAttrs.meta // {
