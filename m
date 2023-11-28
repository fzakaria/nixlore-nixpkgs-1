From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-generate-config: correct search command
Date: Tue, 28 Nov 2023 18:03:49 +0000
Message-ID: <270703.patch.eb8678e241a3@nixpkgs.nixlore.dev>
In-Reply-To: <270703@nixpkgs.nixlore.dev>
References: <270703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270703/commits/eb8678e241a39a131fc0a9eb8e29b7c78e316215
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this line dates from 2018-04-27...
 (e8d5070e23203163afb6450a6d82fc59e0012580)
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 1adf1ea39424..8060f15fda91 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -140,7 +140,7 @@ let
       # programs.firefox.enable = true;
 
       # List packages installed in system profile. To search, run:
-      # \$ nix search wget
+      # \$ nix search --extra-experimental-features "nix-command flakes" nixpkgs wget
       # environment.systemPackages = with pkgs; [
       #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
       #   wget
