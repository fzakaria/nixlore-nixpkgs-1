From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/minimal: remove programs.ssh.setXAuthLocation
Date: Wed, 30 Oct 2024 08:01:46 +0000
Message-ID: <352311.patch.9ea79affa90e@nixpkgs.nixlore.dev>
In-Reply-To: <352311@nixpkgs.nixlore.dev>
References: <352311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352311/commits/9ea79affa90e22979324ffb377203add21a41ae6
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/pull/341734#issuecomment-2416239664
---
 nixos/modules/profiles/minimal.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index df21b75c82b1..4ca2b8cc207f 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -29,8 +29,6 @@ with lib;
 
   programs.command-not-found.enable = mkDefault false;
 
-  programs.ssh.setXAuthLocation = mkDefault false;
-
   services.logrotate.enable = mkDefault false;
 
   services.udisks2.enable = mkDefault false;
