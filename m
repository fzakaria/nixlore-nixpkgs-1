From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] picom-pijulius: remove unnecessary dependencies
Date: Wed, 13 Nov 2024 08:20:08 +0000
Message-ID: <355617.patch.6cd4419ebe8e@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/6cd4419ebe8ec025cebb252871ba9da8c10f9e7c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 0ed9ff42c6cd..d12a245c3226 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -3,8 +3,6 @@
   lib,
   writeShellScript,
   fetchFromGitHub,
-  pcre,
-  asciidoctor,
   unstableGitUpdater
 }:
 picom.overrideAttrs (previousAttrs: {
@@ -18,9 +16,6 @@ picom.overrideAttrs (previousAttrs: {
     hash = "sha256-om4vHKXA1FFy6b6DrmVunfOMco3SZxiNoIYyXK+j7k8=";
   };
 
-  buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ pcre ];
-  nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ asciidoctor ];
-
   dontVersionCheck = true;
 
   meta = {
