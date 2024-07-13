From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/37] magpie: use validatePkgConfig hook
Date: Sat, 13 Jul 2024 01:08:46 +0000
Message-ID: <326687.patch.285f1f32d973@nixpkgs.nixlore.dev>
In-Reply-To: <326687@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687/commits/285f1f32d97357db12cda7a93b17bb10e939261b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magpie/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
index fa234e668872..3f9dfda74a05 100644
--- a/pkgs/by-name/ma/magpie/package.nix
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -34,6 +34,7 @@
   libwacom,
   mesa,
   meson,
+  validatePkgConfig,
   xorgserver,
   python3,
   wrapGAppsHook3,
@@ -95,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     pkg-config
     python3
+    validatePkgConfig
     wrapGAppsHook3
     gi-docgen
     xorgserver
