From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: add marcusramberg as maintainer
Date: Sat, 31 May 2025 16:00:20 +0000
Message-ID: <412700.patch.3c9f7a1e7e20@nixpkgs.nixlore.dev>
In-Reply-To: <412700@nixpkgs.nixlore.dev>
References: <412700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412700/commits/3c9f7a1e7e20522dd8c4e4ef5544c7c1ae3b5ec6
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
