From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cbqn: 0.8.0 -> 0.9.0
Date: Tue, 25 Mar 2025 13:09:28 +0000
Message-ID: <393072.patch.13c60530f778@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072/commits/13c60530f778e258b8983b7abb0b4171858ba676
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also other sources were updated:
- cbqn-bytecode: 0-unstable-2024-09-15 -> 0-unstable-2025-03-16
- replxx: didn't change
- singeli: 0-unstable-2024-09-29 -> 0-unstable-2025-03-13
---
 .../interpreters/bqn/cbqn/sources.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/sources.nix b/pkgs/development/interpreters/bqn/cbqn/sources.nix
index 7d21beb8ebb0..b1fa2e270e35 100644
--- a/pkgs/development/interpreters/bqn/cbqn/sources.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/sources.nix
@@ -11,13 +11,13 @@
     let
       self = {
         pname = "cbqn";
-        version = "0.8.0";
+        version = "0.9.0";
 
         src = fetchFromGitHub {
           owner = "dzaima";
           repo = "CBQN";
           rev = "v${self.version}";
-          hash = "sha256-vmd7CX0jgozysmjKK0p5GM4Qd3vY71q1kcKwfr+6fkw=";
+          hash = "sha256-WGQvnNVnNkz0PR/E5L05KvaaRZ9hgt9gNdzsR9OFYxA=";
         };
       };
     in
@@ -25,13 +25,13 @@
 
   cbqn-bytecode = {
     pname = "cbqn-bytecode";
-    version = "0-unstable-2024-09-15";
+    version = "0-unstable-2025-03-16";
 
     src = fetchFromGitHub {
       owner = "dzaima";
       repo = "cbqnBytecode";
-      rev = "c7d83937710889591bad3525077afc30a21e5148";
-      hash = "sha256-bEHyiJusddBuTk7MZX1NGvkj66WeOJv5qxBQV6Uhs1E=";
+      rev = "0bdfb86d438a970b983afbca93011ebd92152b88";
+      hash = "sha256-oUM4UwLy9tusTFLlaZbbHfFqKEcqd9Mh4tTqiyvMyvo=";
     };
   };
 
@@ -49,13 +49,13 @@
 
   singeli = {
     pname = "singeli";
-    version = "0-unstable-2024-09-29";
+    version = "0-unstable-2025-03-13";
 
     src = fetchFromGitHub {
       owner = "mlochbaum";
       repo = "Singeli";
-      rev = "b43f3999b0c5a40b43ceee258fbe6bb8245d06af";
-      hash = "sha256-tf5mYIV368Y2cgYJ0U4OZQxuN6kldHUKi9oSjAHbA4Y=";
+      rev = "53f42ce4331176d281fa577408ec5a652bdd9127";
+      hash = "sha256-NbCNd/m0SdX2/aabeOhAzEYc5CcT/r75NR5ScuYj77c=";
     };
   };
 }
