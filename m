From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bash-language-server: add meta.changelog and maintainer gepbird
Date: Thu, 19 Jun 2025 10:38:50 +0000
Message-ID: <418130.patch.32a1066961d1@nixpkgs.nixlore.dev>
In-Reply-To: <418130@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130/commits/32a1066961d14f6c79ab1222d95b344826e489e9
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-language-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index ee5312d2a2b8..49e85c9f6661 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -78,9 +78,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Language server for Bash";
     homepage = "https://github.com/bash-lsp/bash-language-server";
+    changelog = "https://github.com/bash-lsp/bash-language-server/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       doronbehar
+      gepbird
     ];
     mainProgram = "bash-language-server";
     platforms = lib.platforms.all;
