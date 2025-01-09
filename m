From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: use qt6 version of kdialog
Date: Thu, 09 Jan 2025 22:28:32 +0000
Message-ID: <372495.patch.b67afb20827e@nixpkgs.nixlore.dev>
In-Reply-To: <372495@nixpkgs.nixlore.dev>
References: <372495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372495/commits/b67afb20827eddb70e793fd480d931e7acd9f58a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 5 will be dead soon (hopefully).
---
 pkgs/games/heroic/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index f5b746938845..fb1b633d22b2 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -26,7 +26,7 @@ buildFHSEnv {
       curl
       gawk
       zenity
-      plasma5Packages.kdialog
+      kdePackages.kdialog
       mangohud
       nettools
       opencl-headers
