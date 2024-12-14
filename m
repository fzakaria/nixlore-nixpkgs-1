From: "Massimo Gengarelli" <massimo.gengarelli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: 1.25.0 -> 1.26.0
Date: Sat, 14 Dec 2024 16:41:06 +0000
Message-ID: <365212.patch.85eaae21d83a@nixpkgs.nixlore.dev>
In-Reply-To: <365212@nixpkgs.nixlore.dev>
References: <365212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365212/commits/85eaae21d83a9464914521f6b13e72cc4b4a00d2
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index c92a2c09b4e7..9540150734a7 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-pass";
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchurl {
     url = "https://proton.me/download/pass/linux/x64/proton-pass_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-gilHkk9vVxnYJKy79lDrlMd8uWys50TEUbGaHVr958o=";
+    hash = "sha256:1qmc2yj9vyccl0s0i5fvq1pgg0aba87pzfrp1hbs9hvx0nwx9n5m";
   };
 
   dontConfigure = true;
