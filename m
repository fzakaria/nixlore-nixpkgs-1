From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/maintainers/scripts/azure-new: remove stateVersion assignment
Date: Fri, 27 Oct 2023 09:12:43 +0000
Message-ID: <263744.patch.100931cca688@nixpkgs.nixlore.dev>
In-Reply-To: <263744@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744/commits/100931cca688ad500ab92b32b6711dd13428603b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really have the user set it, or at least have a warning.
---
 nixos/maintainers/scripts/azure-new/examples/basic/system.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
index d283742701d1..d1044802e1f0 100644
--- a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
+++ b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
@@ -21,7 +21,6 @@ in
 
   virtualisation.azureImage.diskSize = 2500;
 
-  system.stateVersion = "20.03";
   boot.kernelPackages = pkgs.linuxPackages_latest;
 
   # test user doesn't have a password
