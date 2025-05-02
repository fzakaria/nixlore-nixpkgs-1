From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yuzu: add nyanloutre as maintainer
Date: Fri, 02 May 2025 21:45:51 +0000
Message-ID: <403752.patch.cfdcbb9ce1f3@nixpkgs.nixlore.dev>
In-Reply-To: <403752@nixpkgs.nixlore.dev>
References: <403752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403752/commits/cfdcbb9ce1f377d4b2641fce63550894aab14b0d
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index 697c6f390653..fe556bb3a429 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -217,7 +217,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit homepage;
     inherit mainProgram;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ liberodark ];
+    maintainers = with lib.maintainers; [
+      liberodark
+      nyanloutre
+    ];
     license = with lib.licenses; [
       gpl3Plus
       # Icons
