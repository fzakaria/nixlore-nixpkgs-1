From: "Heitor Pascoal de Bittencourt" <heitorpbittencourt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: 5.0.0 -> 5.0.1
Date: Wed, 12 Feb 2025 13:45:48 +0000
Message-ID: <381459.patch.7d1aada7dd39@nixpkgs.nixlore.dev>
In-Reply-To: <381459@nixpkgs.nixlore.dev>
References: <381459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381459/commits/7d1aada7dd3993207850fc321d813762ac4716bd
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/darktable-org/darktable/releases/tag/release-5.0.1

Fix #380973
---
 pkgs/by-name/da/darktable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 523f2aaa1541..2ab187fa7fe2 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -80,12 +80,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.0.0";
+  version = "5.0.1";
   pname = "darktable";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    hash = "sha256-6qE25uYku1MScoLiaq+gRBq8wYm1U3FGXh9aikk/o6E=";
+    hash = "sha256-SpGNCU67qYPvZ6EMxxXD1+jKc4AJkgqf9l0zQXtt2YQ=";
   };
 
   nativeBuildInputs = [
