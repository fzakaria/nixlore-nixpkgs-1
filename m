From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hieroglyphic: 1.1.0 -> 2.0.0
Date: Mon, 16 Dec 2024 09:53:09 +0000
Message-ID: <365554.patch.186338efa497@nixpkgs.nixlore.dev>
In-Reply-To: <365554@nixpkgs.nixlore.dev>
References: <365554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365554/commits/186338efa497ee7c04b1b0737df4fb7d3d88d5dc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FineFindus/Hieroglyphic/releases/tag/v2.0.0
Diff: https://github.com/FineFindus/Hieroglyphic/compare/v1.1.0...v2.0.0
---
 pkgs/by-name/hi/hieroglyphic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
index 25201e78b117..3af636f97afc 100644
--- a/pkgs/by-name/hi/hieroglyphic/package.nix
+++ b/pkgs/by-name/hi/hieroglyphic/package.nix
@@ -19,18 +19,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hieroglyphic";
-  version = "1.1.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "FineFindus";
     repo = "Hieroglyphic";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-8UUFatJwtxqumhHd0aiPk6nKsaaF/jIIqMFxXye0X8U=";
+    hash = "sha256-bRxG+NHwHPJ2J/zTFks6M/Uy7XQ0cm8FBzlBC4yORm4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JHlvSo5wl0G9yF9KIwFXILu7T0Pv6f6JC0Q90wfuD94=";
+    hash = "sha256-8vo6pV04M8+FYzFpG4zcJAkOu2BcHzkPsiu9/2IQCmM=";
   };
 
   nativeBuildInputs = [
