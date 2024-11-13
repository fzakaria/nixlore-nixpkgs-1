From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2024-09-27 -> 1.21.1-unstable-2024-10-29
Date: Wed, 13 Nov 2024 13:49:22 +0000
Message-ID: <355673.patch.769546f62e0d@nixpkgs.nixlore.dev>
In-Reply-To: <355673@nixpkgs.nixlore.dev>
References: <355673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355673/commits/769546f62e0d492182ec84d051b568a9b6d1397b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index baf3e92a60b0..8fc88e9929c9 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2024-09-27";
+  version = "1.21.1-unstable-2024-10-29";
 
   nativeBuildInputs = [
     gnu-efi
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "3f4f843920afdc1d808a8b20354cf3eca481401a";
-    hash = "sha256-+Zpl8xhiWrnkFVL+DLuV0N9pn6hjw5JxDMxeDmfcNS4=";
+    rev = "8fc11d8a4ad41f15af3d081250865f971312d871";
+    hash = "sha256-yR+Idz0of6T++D9GPA97MbZCLx3TDumn34B5Z7EHt4Y=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
