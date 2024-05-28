From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profiles/installation-device: Change type to int
Date: Tue, 28 May 2024 21:17:55 +0000
Message-ID: <315446.patch.01d17c0ad8a1@nixpkgs.nixlore.dev>
In-Reply-To: <315446@nixpkgs.nixlore.dev>
References: <315446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315446/commits/01d17c0ad8a1a98eaaa7810f3a9cb7755b8e893e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/installation-device.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 0b10c0414147..b41cd126a8e7 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -93,7 +93,7 @@ with lib;
     # fairly often, preventing processes such as nix-worker or
     # download-using-manifests.pl from forking even if there is
     # plenty of free memory.
-    boot.kernel.sysctl."vm.overcommit_memory" = "1";
+    boot.kernel.sysctl."vm.overcommit_memory" = 1;
 
     # To speed up installation a little bit, include the complete
     # stdenv in the Nix store on the CD.
