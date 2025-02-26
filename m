From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: 6.7.1 -> 6.7.2
Date: Wed, 26 Feb 2025 23:43:37 +0000
Message-ID: <385417.patch.a1f27c9541a3@nixpkgs.nixlore.dev>
In-Reply-To: <385417@nixpkgs.nixlore.dev>
References: <385417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385417/commits/a1f27c9541a3cd0f4f13d87d58e0e4654d045aaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdeaae7690692397129e203afa830926f53b4e5c)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 1641616f8d7c..cb8cce6a97a7 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,7 +2,7 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_6_7;
   wordpress_6_7 = {
-    version = "6.7.1";
-    hash = "sha256-M1Kc1jjIRQB+jg0myR1gycFrgiyEnI3urQPQyFGibes=";
+    version = "6.7.2";
+    hash = "sha256-z9nIPPqd2gNRiY6ptz9YmVyBeZSlQkvhh3f4PohqPPY=";
   };
 }
