From: "ReStranger" <strengerplayr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-dock-hyprland: Fix hash
Date: Mon, 13 Jan 2025 17:09:35 +0000
Message-ID: <373503.patch.5af721e3619b@nixpkgs.nixlore.dev>
In-Reply-To: <373503@nixpkgs.nixlore.dev>
References: <373503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373503/commits/5af721e3619b2a99ddf2dc7eff42d2d7f33fbfb7
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ReStranger <strengerplayr@gmail.com>
---
 pkgs/by-name/nw/nwg-dock-hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-dock-hyprland/package.nix b/pkgs/by-name/nw/nwg-dock-hyprland/package.nix
index 7473acb9ac14..51fe66380253 100644
--- a/pkgs/by-name/nw/nwg-dock-hyprland/package.nix
+++ b/pkgs/by-name/nw/nwg-dock-hyprland/package.nix
@@ -16,10 +16,10 @@ buildGoModule rec {
     owner = "nwg-piotr";
     repo = "nwg-dock-hyprland";
     tag = "v${version}";
-    hash = "sha256-MujQMrqyxKl32cIzy7JHDeUIDEqDzFp6mr7pM3y9xng=";
+    hash = "sha256-IKdXH2UK2CBZTHY8c9eN6JSbqsF4OpIHYH14XEKyrM0=";
   };
 
-  vendorHash = "sha256-cAfKmcBf2hu3eP6a4ELEeNyPOYXi3chLkbHKFks14I0=";
+  vendorHash = "sha256-ZUk3Pust9+Ei7s4ArNtTqBIWhxlzFjXcmDePBUYCaEU=";
 
   ldflags = [
     "-s"
