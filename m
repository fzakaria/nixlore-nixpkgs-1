From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neohtop: remove incorrect duplicate libsoup dependency
Date: Sun, 20 Apr 2025 11:09:54 +0000
Message-ID: <400316.patch.e0ec3c89dda6@nixpkgs.nixlore.dev>
In-Reply-To: <400316@nixpkgs.nixlore.dev>
References: <400316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400316/commits/e0ec3c89dda6dc0fe5c76e4e4fe4189c7d1d569c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neohtop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
index 14a83ec87048..4ed54a841699 100644
--- a/pkgs/by-name/ne/neohtop/package.nix
+++ b/pkgs/by-name/ne/neohtop/package.nix
@@ -11,7 +11,6 @@
   fetchFromGitHub,
   glib,
   gtk3,
-  libsoup_2_4,
   openssl,
   nix-update-script,
 }:
@@ -51,7 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     gtk3
     openssl
-    libsoup_2_4
     webkitgtk_4_1
   ];
 
