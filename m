From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rkdeveloptool-pine64: remove adisbladis as maintainer
Date: Sun, 22 Dec 2024 23:00:50 +0000
Message-ID: <367484.patch.97258c2cc1f2@nixpkgs.nixlore.dev>
In-Reply-To: <367484@nixpkgs.nixlore.dev>
References: <367484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367484/commits/97258c2cc1f29b320218f30d96f93c6d2ad54102
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rk/rkdeveloptool-pine64/package.nix        | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
index fd46328ebe0e..e2e9f580a603 100644
--- a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
@@ -38,15 +38,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ libusb1 ];
 
-  meta =
-    let
-      inherit (lib) maintainers;
-    in
-    {
-      homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
-      description = "Tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
-      license = lib.licenses.gpl2Only;
-      maintainers = [ maintainers.adisbladis ];
-      mainProgram = "rkdeveloptool";
-    };
+  meta = {
+    homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
+    description = "Tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ ];
+    mainProgram = "rkdeveloptool";
+  };
 }
