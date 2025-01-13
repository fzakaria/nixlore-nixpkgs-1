From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages_5_3.merlin: Init at 5.4.1-503
Date: Mon, 13 Jan 2025 14:50:04 +0000
Message-ID: <373475.patch.439bb0b7acc0@nixpkgs.nixlore.dev>
In-Reply-To: <373475@nixpkgs.nixlore.dev>
References: <373475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373475/commits/439bb0b7acc021154669fd6df4ccb5e1a24b742d
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 2e206d850c6b..e0138c742c68 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -28,6 +28,7 @@
       "5.1.1" = "4.17.1-501";
       "5.2.0" = "5.2.1-502";
       "5.2.1" = "5.2.1-502";
+      "5.3.0" = "5.4.1-503";
     }
     ."${ocaml.version}",
 }:
@@ -43,6 +44,7 @@ let
     "4.17.1-414" = "sha256-vz+AbvSGMgU4YdVLc73vlTm6QhivAh2LCsrY435kX8Y=";
     "4.17.1-501" = "sha256-N2cHqocfCeljlFbT++S4miHJrXXHdOlMu75n+EKwpQA=";
     "5.2.1-502" = "sha256-XALccbLTG2GYUcFKlluRxlCk281Jv1YATu5h4MWNWEw=";
+    "5.4.1-503" = "sha256-SbO0x3jBISX8dAXnN5CwsxLV15dJ3XPUg4tlYqJTMCI=";
   };
 
 in
