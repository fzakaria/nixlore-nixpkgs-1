From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vivaldi: add marcusramberg as maintainer
Date: Sat, 31 May 2025 20:20:18 +0000
Message-ID: <412755.patch.473c26df78c8@nixpkgs.nixlore.dev>
In-Reply-To: <412755@nixpkgs.nixlore.dev>
References: <412755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412755/commits/473c26df78c8bf136d0d6f5493e730ef377ca2cd
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c9f7a1e7e20522dd8c4e4ef5544c7c1ae3b5ec6)
---
 pkgs/by-name/vi/vivaldi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f87840e7afe7..921b5363defc 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -233,7 +233,10 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "vivaldi";
-    maintainers = with lib.maintainers; [ rewine ];
+    maintainers = with lib.maintainers; [
+      marcusramberg
+      rewine
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
