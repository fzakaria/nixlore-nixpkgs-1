From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-06-17 -> 1.21.1-unstable-2025-06-26
Date: Fri, 27 Jun 2025 14:38:13 +0000
Message-ID: <420548.patch.175dca9eefc0@nixpkgs.nixlore.dev>
In-Reply-To: <420548@nixpkgs.nixlore.dev>
References: <420548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420548/commits/175dca9eefc03d30fb4d426b630ea7dcf21dab6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 547f953eb665..7d737bd454df 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-06-17";
+  version = "1.21.1-unstable-2025-06-26";
 
   nativeBuildInputs = [
     mtools
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "60e167c00b138fdb162e7b2192e9cbb196ed3cbd";
-    hash = "sha256-RaYu3gvqAxA+vEJdLOLMbCRtrt+PyrRd/Wqyj2hXYZU=";
+    rev = "4262328c13a3ec085eac7c6c58fbed27d2466a0d";
+    hash = "sha256-FvYGM+NApTloA7vV1KPpsAzIT7oZ2GK6rKw+3mosvTA=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
