From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] affine: 0.15.7 -> 0.16.0
Date: Sat, 10 Aug 2024 00:16:55 +0000
Message-ID: <333567.patch.efd035075687@nixpkgs.nixlore.dev>
In-Reply-To: <333567@nixpkgs.nixlore.dev>
References: <333567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333567/commits/efd035075687667b0e0ef27d18700c4f23f84f24
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/toeverything/AFFiNE/releases/tag/v0.16.0
---
 pkgs/by-name/af/affine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index 229d32bc1df8..af1e981e0ca5 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -16,10 +16,10 @@ stdenvNoCC.mkDerivation (finalAttrs: let
   };
 in {
   pname = "affine";
-  version = "0.15.7";
+  version = "0.16.0";
   src = fetchurl {
     url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
-    hash = "sha256-CbbCYcZ6z5Prj9GwIoneHU3LUsae0S4o40LgunLmQ8s=";
+    hash = "sha256-6F6BzEnseqdzkEUVgUa9eu7MkyNsvucK9lGL+dsKhwc=";
   };
   nativeBuildInputs = [
     copyDesktopItems
