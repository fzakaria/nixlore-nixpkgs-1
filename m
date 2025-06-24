From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.merlin: 5.4.1-503 -> 5.5-503
Date: Tue, 24 Jun 2025 19:34:22 +0000
Message-ID: <419663.patch.0e80934ef22b@nixpkgs.nixlore.dev>
In-Reply-To: <419663@nixpkgs.nixlore.dev>
References: <419663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419663/commits/0e80934ef22b3f63bfb5382d99be4794abe203f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index a7673d2427ff..bd170a371ca2 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -28,7 +28,7 @@
       "5.1.1" = "4.17.1-501";
       "5.2.0" = "5.3-502";
       "5.2.1" = "5.3-502";
-      "5.3.0" = "5.4.1-503";
+      "5.3.0" = "5.5-503";
     }
     ."${ocaml.version}",
 }:
@@ -44,7 +44,7 @@ let
     "4.18-414" = "sha256-9tb3omYUHjWMGoaWEsgTXIWRhdVH6julya17tn/jDME=";
     "4.17.1-501" = "sha256-N2cHqocfCeljlFbT++S4miHJrXXHdOlMu75n+EKwpQA=";
     "5.3-502" = "sha256-LOpG8SOX+m4x7wwNT14Rwc/ZFu5JQgaUAFyV67OqJLw=";
-    "5.4.1-503" = "sha256-SbO0x3jBISX8dAXnN5CwsxLV15dJ3XPUg4tlYqJTMCI=";
+    "5.5-503" = "sha256-Z9o7NPL+oHZ4JnMJ9h2kosbwgpjeDcWWVbjTD9gmmvE=";
   };
 
 in
