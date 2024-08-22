From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: 8.13 -> 8.14
Date: Thu, 22 Aug 2024 19:03:42 +0000
Message-ID: <336598.patch.3238b16ece23@nixpkgs.nixlore.dev>
In-Reply-To: <336598@nixpkgs.nixlore.dev>
References: <336598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336598/commits/3238b16ece23573e77b00221e7982ceea0e786bb
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://blog.racket-lang.org/2024/08/racket-v8-14.html
---
 pkgs/development/interpreters/racket/default.nix | 4 ++--
 pkgs/development/interpreters/racket/minimal.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 738e3a8e9717..6f06b31b56a6 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -65,7 +65,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "racket";
-  version = "8.13"; # always change at once with ./minimal.nix
+  version = "8.14"; # always change at once with ./minimal.nix
 
   src =
     (lib.makeOverridable (
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     ))
       {
         name = "${pname}-${version}";
-        hash = "sha256-AB4EkgRAtlic9i1Wd9GMwv9q6Puvd+Y7iozyCJBoX7w=";
+        hash = "sha256-qrjMDbM27S04KAPHCK1VqV/FKkQ2yRL2FvfEnUhFriw=";
       };
 
   FONTCONFIG_FILE = fontsConf;
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 42cf8de9526d..3314f6d02a64 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -5,7 +5,7 @@ racket.overrideAttrs (oldAttrs: rec {
   version = oldAttrs.version;
   src = oldAttrs.src.override {
     name = "${pname}-${version}";
-    hash = "sha256-9fotAmBj72eRl+n4Paigs+PQs8BezUqWLEzjI6RBYzc=";
+    hash = "sha256-/BhnyIw4QQ2aMKW8FDJlsalSW3pTLqP74CXJ15td5so=";
   };
 
   meta = oldAttrs.meta // {
