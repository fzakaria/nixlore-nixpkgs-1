From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lxc-container: add adamcstephens as maintainer
Date: Thu, 02 Nov 2023 03:36:07 +0000
Message-ID: <264929.patch.0fdef67e07d3@nixpkgs.nixlore.dev>
In-Reply-To: <264929@nixpkgs.nixlore.dev>
References: <264929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264929/commits/0fdef67e07d3297e626b42f361c155e38f447a62
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxc-container.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 3471db974a15..4db4df02fe8c 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -1,6 +1,8 @@
 { lib, config, pkgs, ... }:
 
 {
+  meta.maintainers = with lib.maintainers; [ adamcstephens ];
+
   imports = [
     ./lxc-instance-common.nix
 
