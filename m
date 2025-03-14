From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayimg: 3.8 -> 3.9
Date: Fri, 14 Mar 2025 16:35:23 +0000
Message-ID: <389867.patch.83a0000e79a6@nixpkgs.nixlore.dev>
In-Reply-To: <389867@nixpkgs.nixlore.dev>
References: <389867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389867/commits/83a0000e79a66f5b801530572bb2437930be6e2e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayimg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
index ecff75270285..1420a6374fe0 100644
--- a/pkgs/by-name/sw/swayimg/package.nix
+++ b/pkgs/by-name/sw/swayimg/package.nix
@@ -22,6 +22,7 @@
   libexif,
   libavif,
   libsixel,
+  libraw,
   openexr_3,
   bash-completion,
   testers,
@@ -30,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swayimg";
-  version = "3.8";
+  version = "3.9";
 
   src = fetchFromGitHub {
     owner = "artemsen";
     repo = "swayimg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nPmVUJy5hlWk6Q+s6rRBEzlJvpDKLStKTRjLwj7iA/c=";
+    hash = "sha256-QPTODuVVDQCP7Ix63F0J0tOzfg5Q9B4GXaxjuTerkI0=";
   };
 
   strictDeps = true;
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libexif
     libavif
     libsixel
+    libraw
     openexr_3
   ];
 
