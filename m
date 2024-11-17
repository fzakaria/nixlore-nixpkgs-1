From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sydbox: add getchoo to maintainers
Date: Sun, 17 Nov 2024 20:05:26 +0000
Message-ID: <356793.patch.bf6dafd182e0@nixpkgs.nixlore.dev>
In-Reply-To: <356793@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793/commits/bf6dafd182e0bca3ea81f80f9b99f29dacb84e04
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 236ac53adc33..7ed691b22bab 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -79,7 +79,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://sydbox.exherbo.org/";
     changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v${version}/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = with lib.maintainers; [
+      mvs
+      getchoo
+    ];
     mainProgram = "syd";
     platforms = lib.platforms.linux;
   };
