From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swayfx-unwrapped: add eclairevoyant to maintainers
Date: Sun, 26 Nov 2023 03:27:27 +0000
Message-ID: <270031.patch.967bdf922366@nixpkgs.nixlore.dev>
In-Reply-To: <270031@nixpkgs.nixlore.dev>
References: <270031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270031/commits/967bdf9223667bf5e6aef54eda6adac901daca1e
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/fx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/fx.nix b/pkgs/applications/window-managers/sway/fx.nix
index 7ea687ccaacd..d8ca9cfb7f48 100644
--- a/pkgs/applications/window-managers/sway/fx.nix
+++ b/pkgs/applications/window-managers/sway/fx.nix
@@ -28,7 +28,7 @@ sway-unwrapped.overrideAttrs (oldAttrs: rec {
     description = "Sway, but with eye candy!";
     homepage = "https://github.com/WillPower3309/swayfx";
     license = licenses.mit;
-    maintainers = with maintainers; [ ricarch97 ];
+    maintainers = with maintainers; [ eclairevoyant ricarch97 ];
     platforms = platforms.linux;
     mainProgram = "sway";
 
