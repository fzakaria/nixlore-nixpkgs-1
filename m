From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mergiraf: add meta.downloadPage
Date: Sun, 08 Jun 2025 20:52:06 +0000
Message-ID: <415112.patch.2b72e2d70660@nixpkgs.nixlore.dev>
In-Reply-To: <415112@nixpkgs.nixlore.dev>
References: <415112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415112/commits/2b72e2d7066024e0ca59ba18a625b830d70de08f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a4403a17e241be9e17539d0ad2bd6c4d9ae1889)
---
 pkgs/by-name/me/mergiraf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index b68794033f6f..9b6e1f3cabd4 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -36,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Syntax-aware git merge driver for a growing collection of programming languages and file formats";
     homepage = "https://mergiraf.org/";
+    downloadPage = "https://codeberg.org/mergiraf/mergiraf";
     changelog = "https://codeberg.org/mergiraf/mergiraf/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
