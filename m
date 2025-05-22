From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fish-lsp: add llakala as maintainer
Date: Thu, 22 May 2025 15:38:03 +0000
Message-ID: <409806.patch.92366a97375f@nixpkgs.nixlore.dev>
In-Reply-To: <409806@nixpkgs.nixlore.dev>
References: <409806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409806/commits/92366a97375f68697dd1c5e15a064f4b1fa2ca52
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index 227edead777b..7c80ec11e209 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ndonfris/fish-lsp";
     license = lib.licenses.mit;
     mainProgram = "fish-lsp";
-    maintainers = with lib.maintainers; [ petertriho ];
+    maintainers = with lib.maintainers; [
+      llakala
+      petertriho
+    ];
     platforms = lib.platforms.unix;
   };
 })
