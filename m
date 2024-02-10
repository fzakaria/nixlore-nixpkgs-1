From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/qemu-vm: removed use of lib.mdDoc
Date: Sat, 10 Feb 2024 17:03:51 +0000
Message-ID: <287821.patch.5612e8ba7b8c@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/5612e8ba7b8c95820ff2a89c9da62dc84e2c55d7
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index f839676c24dd..82b6ff0ee9d6 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -477,7 +477,7 @@ in
             options.securityModel = mkOption {
               type = types.enum [ "passthrough" "mapped-xattr" "mapped-file" "none" ];
               default = "mapped-xattr";
-              description = lib.mdDoc ''
+              description = ''
                 The security model to use for this share:
 
                 - `passthrough`: files are stored using the same credentials as they are created on the guest (this requires QEMU to run as root)
