From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] backward-cpp: add phodina as maintainer
Date: Sat, 26 Apr 2025 13:10:35 +0000
Message-ID: <402019.patch.59dadfa4fc6e@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/59dadfa4fc6e2f657a5e023aa8c406d63062652e
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backward-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backward-cpp/package.nix b/pkgs/by-name/ba/backward-cpp/package.nix
index c7acd08002f5..6b20e0d5b51a 100644
--- a/pkgs/by-name/ba/backward-cpp/package.nix
+++ b/pkgs/by-name/ba/backward-cpp/package.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bombela/backward-cpp";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ phodina ];
   };
 })
