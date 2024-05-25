From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cbqn: 0.5.0 -> 0.6.0
Date: Sat, 25 May 2024 14:27:55 +0000
Message-ID: <314614.patch.4897c075fccc@nixpkgs.nixlore.dev>
In-Reply-To: <314614@nixpkgs.nixlore.dev>
References: <314614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314614/commits/4897c075fccc8f44c35ffcc5d7600e63c930139c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also other sources were updated:
- cbqn-bytecode: 0-unstable-2023-05-17 -> 0-unstable-2023-12-04
- replxx: didn't change
- singeli: 0-unstable-2023-11-21 -> 0-unstable-2023-12-29
---
 .../interpreters/bqn/cbqn/sources.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/sources.nix b/pkgs/development/interpreters/bqn/cbqn/sources.nix
index bfafca2168e4..15114372327c 100644
--- a/pkgs/development/interpreters/bqn/cbqn/sources.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/sources.nix
@@ -1,5 +1,6 @@
 # Sources required to build CBQN
 # Update them all at the same time, or else misbuilds will happen!
+# TODO: automate the update of this file
 
 {
   fetchFromGitHub,
@@ -9,13 +10,13 @@
   cbqn = let
     self = {
       pname = "cbqn";
-      version = "0.5.0";
+      version = "0.6.0";
 
       src = fetchFromGitHub {
         owner = "dzaima";
         repo = "CBQN";
         rev = "v${self.version}";
-        hash = "sha256-PCpePevWQ+aPG6Yx3WqBZ4yTeyJsCGkYMSY6kzGDL1U=";
+        hash = "sha256-hd8Z9x5dy7+KjYBMqLC31QblcLS8aqSsVKXIZc6GBeI=";
       };
     };
   in
@@ -23,13 +24,13 @@
 
   cbqn-bytecode = {
     pname = "cbqn-bytecode";
-    version = "0-unstable-2023-05-17";
+    version = "0-unstable-2023-12-04";
 
     src = fetchFromGitHub {
       owner = "dzaima";
       repo = "cbqnBytecode";
-      rev = "32db4dfbfc753835bf112f3d8ae2991d8aebbe3d";
-      hash = "sha256-9uBPrEESn/rB9u0xXwKaQ7ABveQWPc8LRMPlnI/79kg=";
+      rev = "fd68e7436976d6106349109a2f8955d8d82d5c6a";
+      hash = "sha256-K2bGS3/ALZIL/HQ4bOKJCzeDU+B8UFWwaz8SKN847/0=";
     };
   };
 
@@ -47,13 +48,13 @@
 
   singeli = {
     pname = "singeli";
-    version = "0-unstable-2023-11-21";
+    version = "0-unstable-2023-12-29";
 
     src = fetchFromGitHub {
       owner = "mlochbaum";
       repo = "Singeli";
-      rev = "528faaf9e2a7f4f3434365bcd91d6c18c87c4f08";
-      hash = "sha256-/z1KHqflCqPGC9JU80jtgqdk2mkX06eWSziuf4TU4TM=";
+      rev = "5f9cbd46c265491ff167a5d9377d1462539dbdd8";
+      hash = "sha256-q8csizarLZhTQ7TaAew4Bz1WB2nM8djxhZfYJNbsro4=";
     };
   };
 }
