From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gns3-server: 2.2.49 -> 2.2.50
Date: Wed, 23 Oct 2024 19:58:10 +0000
Message-ID: <350775.patch.12b4d0ec9700@nixpkgs.nixlore.dev>
In-Reply-To: <350775@nixpkgs.nixlore.dev>
References: <350775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350775/commits/12b4d0ec9700717a6d0b55399a843f70415390bf
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GNS3/gns3-server/compare/v2.2.49...v2.2.50
---
 pkgs/applications/networking/gns3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
index 238b629d4236..62ba3b369e90 100644
--- a/pkgs/applications/networking/gns3/default.nix
+++ b/pkgs/applications/networking/gns3/default.nix
@@ -24,13 +24,13 @@ in
 
   serverStable = mkServer {
     channel = "stable";
-    version = "2.2.49";
-    hash = "sha256-fI49MxA6b2kPkUihLl32a6jo8oHcEwDEjmvSVDj8/So=";
+    version = "2.2.50";
+    hash = "sha256-m5Od3IPn31JaFOtilKh79aISH4lRd+KatSLRqsF8n4Y=";
   };
 
   serverPreview = mkServer {
     channel = "stable";
-    version = "2.2.49";
-    hash = "sha256-fI49MxA6b2kPkUihLl32a6jo8oHcEwDEjmvSVDj8/So=";
+    version = "2.2.50";
+    hash = "sha256-m5Od3IPn31JaFOtilKh79aISH4lRd+KatSLRqsF8n4Y=";
   };
 }
