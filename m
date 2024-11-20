From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cryptomator: add maintainer gepbird
Date: Wed, 20 Nov 2024 00:08:32 +0000
Message-ID: <357433.patch.cabf11fe5566@nixpkgs.nixlore.dev>
In-Reply-To: <357433@nixpkgs.nixlore.dev>
References: <357433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357433/commits/cabf11fe5566e7c9b62e86a364772bf0723cac25
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
