From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] affine: 0.17.0 -> 0.17.5
Date: Thu, 31 Oct 2024 08:16:22 +0000
Message-ID: <352561.patch.66a4ef3f60fe@nixpkgs.nixlore.dev>
In-Reply-To: <352561@nixpkgs.nixlore.dev>
References: <352561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352561/commits/66a4ef3f60fe5974a6d3ec13ee3c3815d63754b9
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index c7530bdd1e70..0dec9b5835b2 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -20,10 +20,10 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "affine";
-    version = "0.17.0";
+    version = "0.17.5";
     src = fetchurl {
       url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
-      hash = "sha256-7Gaiv3XBxpHcI4curNlkN8kXcJZrD4WQS8ciqcabRMs=";
+      hash = "sha256-lK5DDI9CKRneY4AwMI4r1qlGyYtQG4Xi8Ys4I3jawTk=";
     };
     nativeBuildInputs = [
       copyDesktopItems
