From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/lomiri: Add keyboard indicator
Date: Tue, 16 Apr 2024 19:41:33 +0000
Message-ID: <304614.patch.79dcfbace7d6@nixpkgs.nixlore.dev>
In-Reply-To: <304614@nixpkgs.nixlore.dev>
References: <304614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304614/commits/79dcfbace7d64e61610fb53d3c9e8f86c62bc96b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 6ef9c1a4e01a..2a14a24f7a40 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -63,6 +63,7 @@ in
           with pkgs;
           [
             ayatana-indicator-datetime # Clock
+            ayatana-indicator-keyboard # Ability to change keyboard layout
             ayatana-indicator-session # Controls for shutting down etc
           ]
         );
