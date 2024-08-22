From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] typo fix
Date: Thu, 22 Aug 2024 22:25:24 +0000
Message-ID: <336636.patch.0bd47b9d1733@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636/commits/0bd47b9d1733a2017bc8c400fed89f074fc565f3
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index e0755075061d..00205d709e86 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
   # https://github.com/CtrlSpice/otel-desktop-viewer/issues/139
   # https://github.com/NixOS/nixpkgs/issues/301925
   patches = [ ./version-0.1.4.patch ]
-    ++ lib.optional (stdenv.system == "aarch64-darwin") "./go-m1cpu-0.1.6.patch";
+    ++ lib.optional (stdenv.system == "aarch64-darwin") ./go-m1cpu-0.1.6.patch;
 
   subPackages = [ "..." ];
 
