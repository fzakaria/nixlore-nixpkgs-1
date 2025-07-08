From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessreg: 1.1.3 -> 1.1.4
Date: Tue, 08 Jul 2025 21:27:17 +0000
Message-ID: <423620.patch.0f7a0c841913@nixpkgs.nixlore.dev>
In-Reply-To: <423620@nixpkgs.nixlore.dev>
References: <423620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423620/commits/0f7a0c8419137cb96ff1ebfd2c452c67f2f11db0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessreg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sessreg/package.nix b/pkgs/by-name/se/sessreg/package.nix
index 1cbad96cd6e3..ac7e94e12703 100644
--- a/pkgs/by-name/se/sessreg/package.nix
+++ b/pkgs/by-name/se/sessreg/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sessreg";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/sessreg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-AirNXegHfd3E+RmWH3nhAuzV8yKKMzaBr1zQ5zRPrMI=";
+    hash = "sha256-ToW1L09lqTRJdTv7AM61138zF+JNB9wjFH8vEWx4U1A=";
   };
 
   strictDeps = true;
