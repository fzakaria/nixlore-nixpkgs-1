From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2024-12-18 -> 1.21.1-unstable-2025-01-10
Date: Sat, 11 Jan 2025 06:19:15 +0000
Message-ID: <372848.patch.c684d31eaf9c@nixpkgs.nixlore.dev>
In-Reply-To: <372848@nixpkgs.nixlore.dev>
References: <372848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372848/commits/c684d31eaf9ce34a7f2457205c96848841c0ca3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 2a1618da34ae..046b9f34f304 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2024-12-18";
+  version = "1.21.1-unstable-2025-01-10";
 
   nativeBuildInputs = [
     gnu-efi
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "83ba34076ad4ca79be81a71f25303b340c60e7b8";
-    hash = "sha256-nzAU9ZaUa+D6tBv2mq8mXRGCY7dDeSURPVUjJ1Jy7Vg=";
+    rev = "d88eb0a1935942cdeccd3efee38f9765d2f1c235";
+    hash = "sha256-R6ytWBqs0ntOtlc8K4C3gXtDRBa1hf7kpWTRZz9/h4s=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
