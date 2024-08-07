From: "Tali Auster" <me@tali.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alire: only indicate support for linux
Date: Wed, 07 Aug 2024 22:20:50 +0000
Message-ID: <333102.patch.01173b684956@nixpkgs.nixlore.dev>
In-Reply-To: <333102@nixpkgs.nixlore.dev>
References: <333102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333102/commits/01173b684956fec8e39377719560265adac393df
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #332550
---
 pkgs/development/tools/build-managers/alire/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
index cfa6e58ff3a0..3bd2eaf2ecd8 100644
--- a/pkgs/development/tools/build-managers/alire/default.nix
+++ b/pkgs/development/tools/build-managers/alire/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/alire-project/alire/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ atalii ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
     mainProgram = "alr";
   };
 })
