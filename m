From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi8: 8.5.6 -> 8.6.9
Date: Sun, 10 Nov 2024 18:07:11 +0000
Message-ID: <355029.patch.ae223042b651@nixpkgs.nixlore.dev>
In-Reply-To: <355029@nixpkgs.nixlore.dev>
References: <355029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355029/commits/ae223042b6516084dc2ead726b6f5503bcb9dcc5
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 4875e072ca82..7020ff10b736 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -47,8 +47,8 @@ in rec {
   # see https://community.ui.com/releases / https://www.ui.com/download/unifi
 
   unifi8 = generic {
-    version = "8.5.6";
-    suffix = "-1x29lm155t";
-    sha256 = "sha256-ZpCoE8OPb3FcKzf7Nurf9q+g2BpbjZcp1LvWOsV/tpA=";
+    version = "8.6.9";
+    suffix = "-0f45j609pu";
+    sha256 = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
   };
 }
