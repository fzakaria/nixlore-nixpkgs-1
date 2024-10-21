From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.mousepad: 0.6.2 -> 0.6.3
Date: Mon, 21 Oct 2024 12:41:39 +0000
Message-ID: <350229.patch.cdaedcb0ddd6@nixpkgs.nixlore.dev>
In-Reply-To: <350229@nixpkgs.nixlore.dev>
References: <350229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350229/commits/cdaedcb0ddd6c0fc00bb7c14d0257015fdb84ef9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/mousepad/-/compare/mousepad-0.6.2...mousepad-0.6.3
---
 .../xfce/applications/mousepad/default.nix         | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
index a312c0040e99..3bb9389c1e25 100644
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ b/pkgs/desktops/xfce/applications/mousepad/default.nix
@@ -1,6 +1,5 @@
 { lib
 , mkXfceDerivation
-, fetchpatch2
 , gobject-introspection
 , glib
 , gtk3
@@ -15,19 +14,10 @@
 mkXfceDerivation {
   category = "apps";
   pname = "mousepad";
-  version = "0.6.2";
+  version = "0.6.3";
   odd-unstable = false;
 
-  sha256 = "sha256-A4siNxbTf9ObJJg8inPuH7Lo4dckLbFljV6aPFQxRto=";
-
-  patches = [
-    # shortcuts-plugin: Fix shortcuts-editor include
-    # https://gitlab.xfce.org/apps/mousepad/-/merge_requests/131
-    (fetchpatch2 {
-      url = "https://gitlab.xfce.org/apps/mousepad/-/commit/d2eb43ae4d692cc4753647111eb3deebfa26abbb.patch";
-      hash = "sha256-Ldn0ZVmCzqG8lOkeaazkodEMip3lTm/lJEhfsL8TyT8=";
-    })
-  ];
+  sha256 = "sha256-L1txMS86lOEE9tOPTIOr1Gh4lwH7krnAeq4f3yS5kN0=";
 
   nativeBuildInputs = [ gobject-introspection ];
 
