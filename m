From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] identity: reorganize arguments
Date: Wed, 26 Jun 2024 01:01:04 +0000
Message-ID: <322531.patch.5fbc32975cab@nixpkgs.nixlore.dev>
In-Reply-To: <322531@nixpkgs.nixlore.dev>
References: <322531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322531/commits/5fbc32975cabd096820b37b0c46a7f10e6969f27
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index d76b6da6a11b..55731e045e10 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -3,23 +3,21 @@
   stdenv,
   fetchFromGitLab,
   rustPlatform,
-  nix-update-script,
-
-  appstream,
-  blueprint-compiler,
   cargo,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
   rustc,
-  wrapGAppsHook4,
-
+  appstream,
+  blueprint-compiler,
   dav1d,
+  desktop-file-utils,
   gst_all_1,
   gtk4,
   libadwaita,
   libwebp,
+  meson,
+  ninja,
+  pkg-config,
+  nix-update-script,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
