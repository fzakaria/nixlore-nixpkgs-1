From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "expidus.{calculator,file-manager}: pin to flutter v3.19"
Date: Wed, 22 May 2024 15:42:01 +0000
Message-ID: <313711.patch.39a71c0adb5c@nixpkgs.nixlore.dev>
In-Reply-To: <313711@nixpkgs.nixlore.dev>
References: <313711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313711/commits/39a71c0adb5cb58257fa76a434712243e81cdb39
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a22a985f13d58b2bafb4964dd2bdf6376106a2d2.
---
 pkgs/desktops/expidus/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
index 05cd356345e7..0ee812c03975 100644
--- a/pkgs/desktops/expidus/default.nix
+++ b/pkgs/desktops/expidus/default.nix
@@ -1,10 +1,5 @@
-{ callPackage, flutterPackages }:
+{ callPackage }:
 {
-  calculator = callPackage ./calculator {
-    flutter = flutterPackages.v3_19;
-  };
-
-  file-manager = callPackage ./file-manager {
-    flutter = flutterPackages.v3_19;
-  };
+  calculator = callPackage ./calculator {};
+  file-manager = callPackage ./file-manager {};
 }
