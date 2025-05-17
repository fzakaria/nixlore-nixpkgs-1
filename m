From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.ppxlib: 0.33.0 -> 0.36.0
Date: Sat, 17 May 2025 07:35:49 +0000
Message-ID: <407833.patch.7d64b2a621e9@nixpkgs.nixlore.dev>
In-Reply-To: <407833@nixpkgs.nixlore.dev>
References: <407833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407833/commits/7d64b2a621e996e2d8965031e90615cb5b44bac7
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppxlib/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index 3f8ebe6da948..3e6c09a9277e 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -6,7 +6,7 @@
   version ?
     if lib.versionAtLeast ocaml.version "4.07" then
       if lib.versionAtLeast ocaml.version "4.08" then
-        if lib.versionAtLeast ocaml.version "4.11" then "0.33.0" else "0.24.0"
+        if lib.versionAtLeast ocaml.version "4.11" then "0.36.0" else "0.24.0"
       else
         "0.15.0"
     else
@@ -75,14 +75,21 @@ let
       "0.30.0" = {
         sha256 = "sha256-3UpjvenSm0mBDgTXZTk3yTLxd6lByg4ZgratU6xEIRA=";
         min_version = "4.07";
+        max_version = "5.2";
       };
       "0.32.1" = {
         sha256 = "sha256-nbrYvLHItPPfP1i8pgpe0j2GUx8No0tBlshr1YXAnX8=";
         min_version = "4.07";
+        max_version = "5.3";
       };
       "0.33.0" = {
         sha256 = "sha256-/6RO9VHyO3XiHb1pijAxBDE4Gq8UC5/kuBwucKLSxjo=";
         min_version = "4.07";
+        max_version = "5.3";
+      };
+      "0.36.0" = {
+        sha256 = "sha256-WrobzhTFMQhhQTARDIQ9AEv5O9LPOgd4/XCGuFOQpDQ=";
+        min_version = "4.08";
       };
     }
     ."${version}";
