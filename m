From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.merlin: 5.2.1-502 -> 5.4-503
Date: Wed, 27 Nov 2024 13:21:51 +0000
Message-ID: <359575.patch.43041e0d395f@nixpkgs.nixlore.dev>
In-Reply-To: <359575@nixpkgs.nixlore.dev>
References: <359575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359575/commits/43041e0d395f7f82946d1677bff9247dd8529f64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 2e206d850c6b..5f902bdccee9 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -26,8 +26,8 @@
       "5.0.0" = "4.14-500";
       "5.1.0" = "4.17.1-501";
       "5.1.1" = "4.17.1-501";
-      "5.2.0" = "5.2.1-502";
-      "5.2.1" = "5.2.1-502";
+      "5.2.0" = "5.4-503";
+      "5.2.1" = "5.4-503";
     }
     ."${ocaml.version}",
 }:
@@ -42,7 +42,7 @@ let
     "4.16-501" = "sha256-2lvzCbBAZFwpKuRXLMagpwDb0rz8mWrBPI5cODbCHiY=";
     "4.17.1-414" = "sha256-vz+AbvSGMgU4YdVLc73vlTm6QhivAh2LCsrY435kX8Y=";
     "4.17.1-501" = "sha256-N2cHqocfCeljlFbT++S4miHJrXXHdOlMu75n+EKwpQA=";
-    "5.2.1-502" = "sha256-XALccbLTG2GYUcFKlluRxlCk281Jv1YATu5h4MWNWEw=";
+    "5.4-503" = "sha256-8uR4DJqcpUxAMpLn/34Poz06/q4MTnNeFPP5y3SvLLw=";
   };
 
 in
