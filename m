From: "Fournux" <fournux@proton.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_amarok:_3.1.1_=E2=86=92_3.2.2?=
Date: Mon, 17 Feb 2025 18:25:26 +0000
Message-ID: <382887.patch.789938fc73ac@nixpkgs.nixlore.dev>
In-Reply-To: <382887@nixpkgs.nixlore.dev>
References: <382887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382887/commits/789938fc73ac56e7a1f504aa377defc8be1e790f
X-GitHub-Login: Fournux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://invent.kde.org/multimedia/amarok/-/compare/v3.1.1...v3.2.2
---
 pkgs/applications/audio/amarok/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
index 1160c05b6101..b398bf1f4480 100644
--- a/pkgs/applications/audio/amarok/default.nix
+++ b/pkgs/applications/audio/amarok/default.nix
@@ -44,11 +44,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amarok";
-  version = "3.1.1";
+  version = "3.2.2";
 
   src = fetchurl {
     url = "mirror://kde/stable/amarok/${finalAttrs.version}/amarok-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-CrilxE8v6OcEdnWlfmQM54fxyAE0rB5VX8vvzZRyLmY=";
+    sha256 = "sha256-/N48N9H4FezIiTD+bR6k1LCx7Tsz/NMt9VQq+HTdKrA=";
   };
 
   outputs = [
