From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] teamspeak_server: fix meta.platforms
Date: Wed, 29 Jan 2025 13:18:58 +0000
Message-ID: <377748.patch.df1f1e81862e@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748/commits/df1f1e81862edb21ce37ed4a12899cb497163eb6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak_server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teamspeak_server/package.nix b/pkgs/by-name/te/teamspeak_server/package.nix
index 424be4a2d7d9..59ca189f6725 100644
--- a/pkgs/by-name/te/teamspeak_server/package.nix
+++ b/pkgs/by-name/te/teamspeak_server/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     homepage = "https://teamspeak.com/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.teamspeak;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [
       arobyn
       gerschtli
