From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swayfx-unwrapped: fix meta.mainProgram
Date: Sun, 26 Nov 2023 03:27:26 +0000
Message-ID: <270031.patch.c3ba30d1518b@nixpkgs.nixlore.dev>
In-Reply-To: <270031@nixpkgs.nixlore.dev>
References: <270031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270031/commits/c3ba30d1518b1722877d5616b8ea1c154b4c4181
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/fx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/fx.nix b/pkgs/applications/window-managers/sway/fx.nix
index 16ab1903ab01..7ea687ccaacd 100644
--- a/pkgs/applications/window-managers/sway/fx.nix
+++ b/pkgs/applications/window-managers/sway/fx.nix
@@ -30,7 +30,7 @@ sway-unwrapped.overrideAttrs (oldAttrs: rec {
     license = licenses.mit;
     maintainers = with maintainers; [ ricarch97 ];
     platforms = platforms.linux;
-    mainProgram = "swayfx";
+    mainProgram = "sway";
 
     longDescription = ''
       Fork of Sway, an incredible and one of the most well established Wayland
