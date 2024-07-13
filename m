From: "ISHANSH LAL (a.K.a t-RED)" <61790879+lalishansh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update greetd.nix
Date: Sat, 13 Jul 2024 20:27:16 +0000
Message-ID: <326904.patch.457dbfee6759@nixpkgs.nixlore.dev>
In-Reply-To: <326904@nixpkgs.nixlore.dev>
References: <326904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326904/commits/457dbfee67590b97956828925129f27b7443abf9
X-GitHub-Login: lalishansh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome.gnome-keyring is renamed to gnome-keyring
---
 nixos/modules/services/display-managers/greetd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 118a3e1df378..23a6ea81f0a4 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -65,7 +65,7 @@ in
     security.pam.services.greetd = {
       allowNullPassword = true;
       startSession = true;
-      enableGnomeKeyring = mkDefault config.services.gnome.gnome-keyring.enable;
+      enableGnomeKeyring = mkDefault config.services.gnome-keyring.enable;
     };
 
     # This prevents nixos-rebuild from killing greetd by activating getty again
