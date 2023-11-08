From: "tali auster" <taliauster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alire: add meta.mainProgram
Date: Wed, 08 Nov 2023 19:52:16 +0000
Message-ID: <266326.patch.0fdec24519d9@nixpkgs.nixlore.dev>
In-Reply-To: <266326@nixpkgs.nixlore.dev>
References: <266326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266326/commits/0fdec24519d9915db40c6df7fcf0f7b04ac7197f
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/alire/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
index 39124514d042..eaa87d573f8c 100644
--- a/pkgs/development/tools/build-managers/alire/default.nix
+++ b/pkgs/development/tools/build-managers/alire/default.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ atalii ];
     platforms = lib.platforms.unix;
+    mainProgram = "alr";
   };
 })
