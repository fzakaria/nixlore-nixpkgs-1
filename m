From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] skypeforlinux: adopt
Date: Fri, 23 Aug 2024 00:52:04 +0000
Message-ID: <336654.patch.59b24c853fa5@nixpkgs.nixlore.dev>
In-Reply-To: <336654@nixpkgs.nixlore.dev>
References: <336654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336654/commits/59b24c853fa5c9d66e7073f3033f38f86901d867
X-GitHub-Login: Jahn16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other maintainers seem to be inactive.
---
 pkgs/by-name/sk/skypeforlinux/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sk/skypeforlinux/package.nix b/pkgs/by-name/sk/skypeforlinux/package.nix
index 7c7053679d4f..62148ea14f7b 100644
--- a/pkgs/by-name/sk/skypeforlinux/package.nix
+++ b/pkgs/by-name/sk/skypeforlinux/package.nix
@@ -187,10 +187,7 @@ stdenv.mkDerivation {
     changelog = "https://support.microsoft.com/en-us/skype/what-s-new-in-skype-for-windows-mac-linux-and-web-d32f674c-abb3-40a5-a0b7-ee269ca60831";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      panaeon
-      jraygauthier
-    ];
+    maintainers = [ lib.maintainers.mjoerg ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "skypeforlinux";
   };
