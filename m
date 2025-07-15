From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] davs2: limit to x86
Date: Tue, 15 Jul 2025 18:04:56 +0000
Message-ID: <425518.patch.87e52b79d45a@nixpkgs.nixlore.dev>
In-Reply-To: <425518@nixpkgs.nixlore.dev>
References: <425518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425518/commits/87e52b79d45a670ed4e341ecb234d6c0daba90a2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davs2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
index 5c28a0f05b93..0a9d9d4affd6 100644
--- a/pkgs/by-name/da/davs2/package.nix
+++ b/pkgs/by-name/da/davs2/package.nix
@@ -63,6 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "davs2";
     pkgConfigModules = [ "davs2" ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.x86;
   };
 })
