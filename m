From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-01-10 -> 1.21.1-unstable-2025-02-28
Date: Fri, 24 Jan 2025 22:54:31 +0000
Message-ID: <376533.patch.83431438f904@nixpkgs.nixlore.dev>
In-Reply-To: <376533@nixpkgs.nixlore.dev>
References: <376533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376533/commits/83431438f904d6b0a08534aa0789dc9e28af599f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index f603c747e54d..b13a4f11df31 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-01-10";
+  version = "1.21.1-unstable-2025-02-28";
 
   nativeBuildInputs = [
     mtools
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "d88eb0a1935942cdeccd3efee38f9765d2f1c235";
-    hash = "sha256-R6ytWBqs0ntOtlc8K4C3gXtDRBa1hf7kpWTRZz9/h4s=";
+    rev = "be3a78eaf804a2c437aa055d5c1e2f4a1310a0c1";
+    hash = "sha256-W1nLhFc3OttPbDyf8e7OM+kHQajamvNJ550YdTwlOHA=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
