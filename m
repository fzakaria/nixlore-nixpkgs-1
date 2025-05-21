From: "Stefan Weigl-Bosker" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wmenu: add sweiglbosker as maintainer
Date: Wed, 21 May 2025 20:44:38 +0000
Message-ID: <409543.patch.94a3c1a13d87@nixpkgs.nixlore.dev>
In-Reply-To: <409543@nixpkgs.nixlore.dev>
References: <409543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409543/commits/94a3c1a13d87525b351a663d2d129340a9dbdc27
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmenu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
index b58af8aeb359..11f24d59102d 100644
--- a/pkgs/by-name/wm/wmenu/package.nix
+++ b/pkgs/by-name/wm/wmenu/package.nix
@@ -48,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/adnano/wmenu";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ eken ];
+    maintainers = with maintainers; [
+      eken
+      sweiglbosker
+    ];
     mainProgram = "wmenu";
   };
 })
