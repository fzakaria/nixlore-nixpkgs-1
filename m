From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimb: build against libsoup_3
Date: Wed, 16 Apr 2025 09:55:52 +0000
Message-ID: <399156.patch.3a36d6284af8@nixpkgs.nixlore.dev>
In-Reply-To: <399156@nixpkgs.nixlore.dev>
References: <399156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399156/commits/3a36d6284af870d0c03c5637510bd10afe0917e6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimb-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
index 269e78b8c05b..d01cb36edc07 100644
--- a/pkgs/by-name/vi/vimb-unwrapped/package.nix
+++ b/pkgs/by-name/vi/vimb-unwrapped/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  libsoup_2_4,
+  libsoup_3,
   webkitgtk_4_1,
   gtk3,
   glib-networking,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk3
-    libsoup_2_4
+    libsoup_3
     webkitgtk_4_1
     glib-networking
     gsettings-desktop-schemas
