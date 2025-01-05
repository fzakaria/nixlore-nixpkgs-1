From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gromit-mpx: remove unneeded pcre
Date: Sun, 05 Jan 2025 09:01:12 +0000
Message-ID: <371087.patch.4aca1de283fe@nixpkgs.nixlore.dev>
In-Reply-To: <371087@nixpkgs.nixlore.dev>
References: <371087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371087/commits/4aca1de283fe9749f9c24929c446416a401737b7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 8058d7e92880..26ffbe98473e 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   gtk3,
   glib,
-  pcre,
   libappindicator-gtk3,
   libpthreadstubs,
   xorg,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     glib
-    pcre
     libappindicator-gtk3
     libpthreadstubs
     xorg.libXdmcp
