From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Tue, 17 Dec 2024 06:32:17 +0000
Message-ID: <365787.patch.54b5803ecbd5@nixpkgs.nixlore.dev>
In-Reply-To: <365787@nixpkgs.nixlore.dev>
References: <365787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365787/commits/54b5803ecbd5b3988b461adc3c5cc106d14747c1
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This newer version fixes the build against Linux 6.12.
---
 pkgs/os-specific/linux/system76/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/system76/default.nix b/pkgs/os-specific/linux/system76/default.nix
index 80ec862c4c4f..86a0c0a88e65 100644
--- a/pkgs/os-specific/linux/system76/default.nix
+++ b/pkgs/os-specific/linux/system76/default.nix
@@ -5,8 +5,8 @@
   kernel,
 }:
 let
-  version = "1.0.16";
-  hash = "sha256-jsBLy5WDl2l8o/2ccIk1XMqOukeDX5eZ+VH5Dyo5BaA=";
+  version = "1.0.17";
+  hash = "sha256-9/t+Mvfnq0KkPbe1mnrVy4mzNaK7vAgLuhUnOeEvBfI=";
 in
 stdenv.mkDerivation {
   name = "system76-module-${version}-${kernel.version}";
