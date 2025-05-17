From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: 4.0.0 -> 4.0.2
Date: Sat, 17 May 2025 01:27:04 +0000
Message-ID: <407777.patch.c01c8064099b@nixpkgs.nixlore.dev>
In-Reply-To: <407777@nixpkgs.nixlore.dev>
References: <407777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407777/commits/c01c8064099b287a48b0a2a7fc507eedd51a2683
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 455c7e0f4a36..2100fc8343c8 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -14,13 +14,13 @@ assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EF
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnu-efi";
-  version = "4.0.0";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "ncroxon";
     repo = "gnu-efi";
     tag = finalAttrs.version;
-    hash = "sha256-vVtJkAPe5tPDLAFZibnJRC7G7WtOg11JT5QipdO+FIk=";
+    hash = "sha256-oIj0aNY4xU5OcO69TTjh5FcWzzkFd6jbenwzVvTXjqo=";
   };
 
   buildInputs = [ pciutils ];
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       # This is a mess, upstream is aware.
       # The source for these is Fedora's SPDX identifier for this package.
-      # Fedora also has gpl2Only here, but 4.0.0 doesn't have gpl2Only code.
+      # Fedora also has gpl2Only here, but 4.0.2 doesn't have gpl2Only code.
       # However, both upstream and Fedora seems to have missed
       # bsdAxisNoDisclaimerUnmodified and MIT.
       bsd2
