From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] Update nixos/modules/virtualisation/virtualbox-guest.nix
Date: Sat, 08 Jun 2024 16:21:23 +0000
Message-ID: <318311.patch.a70343050aa6@nixpkgs.nixlore.dev>
In-Reply-To: <318311@nixpkgs.nixlore.dev>
References: <318311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318311/commits/a70343050aa6f46d2574ae31e4692ab4a78e25f3
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index d3f92d2519d8..d9334adda827 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -31,8 +31,6 @@ let
   };
 in
 {
-  ###### interface
-
   options.virtualisation.virtualbox.guest = {
     enable = mkOption {
       default = false;
