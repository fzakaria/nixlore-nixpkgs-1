From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: fix desktop entry icon
Date: Sun, 26 Nov 2023 14:20:55 +0000
Message-ID: <270151.patch.7bd31b01508f@nixpkgs.nixlore.dev>
In-Reply-To: <270151@nixpkgs.nixlore.dev>
References: <270151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270151/commits/7bd31b01508f47225977df9b99439e6f44477df5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc388a6dfec012b23797210dc9234dcb27ee8f98)
---
 pkgs/tools/security/iaito/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index 641f7edf2406..5812b1e6cfea 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     install -m755 -Dt $out/bin iaito
     install -m644 -Dt $out/share/metainfo ../org.radare.iaito.appdata.xml
     install -m644 -Dt $out/share/applications ../org.radare.iaito.desktop
-    install -m644 -Dt $out/share/pixmaps ../img/iaito-o.svg
+    install -m644 -Dt $out/share/pixmaps ../img/org.radare.iaito.svg
 
     pushd ../../../${translations_src.name}
     make install -j$NIX_BUILD_CORES PREFIX=$out
