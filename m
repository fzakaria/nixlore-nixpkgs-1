From: "whipplash" <mattsnoopy2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixfmt
Date: Sun, 06 Oct 2024 20:38:35 +0000
Message-ID: <346943.patch.385f00702185@nixpkgs.nixlore.dev>
In-Reply-To: <346943@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943/commits/385f007021851c539b5ec68b5c8d1105fa2dda6b
X-GitHub-Login: mkenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarasa-term-nerdfont/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
index 115d0fa8afcf..b350a758b6ad 100644
--- a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
+++ b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenvNoCC, fetchurl, unzip, }:
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "sarasa-term-sc-nerd";
@@ -35,4 +40,3 @@ stdenvNoCC.mkDerivation rec {
     platforms = platforms.all;
   };
 }
-
