From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cryptomator: add maintainer gepbird
Date: Wed, 12 Mar 2025 13:55:59 +0000
Message-ID: <389232.patch.69ed9de0cec4@nixpkgs.nixlore.dev>
In-Reply-To: <389232@nixpkgs.nixlore.dev>
References: <389232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389232/commits/69ed9de0cec45be4acec549bbaa6fbc1440a2e63
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4927639ec7dae0def69fb7777b79f574c35a5b03)
---
 pkgs/by-name/cr/cryptomator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index efe7c3ecf325..1ebc237936f7 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -121,6 +121,7 @@ maven.buildMavenPackage rec {
     mainProgram = "cryptomator";
     maintainers = with lib.maintainers; [
       bachp
+      gepbird
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [
