From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-generate-config: suggest search.nixos.org
Date: Tue, 28 Nov 2023 18:03:50 +0000
Message-ID: <270703.patch.50f9c6fcf431@nixpkgs.nixlore.dev>
In-Reply-To: <270703@nixpkgs.nixlore.dev>
References: <270703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270703/commits/50f9c6fcf4312eb0438150e3c90086eff74a9763
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

full path to differentiate it from the options page suggested above
---
 nixos/modules/installer/tools/tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 8060f15fda91..d98cf34b60f9 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -141,6 +141,7 @@ let
 
       # List packages installed in system profile. To search, run:
       # \$ nix search --extra-experimental-features "nix-command flakes" nixpkgs wget
+      # or use https://search.nixos.org/packages
       # environment.systemPackages = with pkgs; [
       #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
       #   wget
