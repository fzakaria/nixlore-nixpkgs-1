From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hydra: postgresql is a check dependency only
Date: Wed, 27 Nov 2024 20:16:59 +0000
Message-ID: <359659.patch.e1a79456eb22@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659/commits/e1a79456eb22fcbe9c4a097366ea6ff2b3429977
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index f59f77aff2d4..e6b509b67636 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -152,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     pixz
     boost
-    postgresql
     nlohmann_json
     prometheus-cpp
   ];
@@ -195,6 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     libressl.nc
     openldap
+    postgresql
   ];
 
   env = {
