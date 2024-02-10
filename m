From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/qemu-vm: set security model for 'xchg' directory to 'none'
Date: Sat, 10 Feb 2024 17:03:54 +0000
Message-ID: <287821.patch.c16ff7f9f3f1@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/c16ff7f9f3f15723f77d4db13ef6ad6bb7619933
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index feddd0230721..2456d6d573e7 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1108,6 +1108,7 @@ in
       xchg = {
         source = ''"$TMPDIR"/xchg'';
         securityModel = "none";
+        securityModel = "none";
         target = "/tmp/xchg";
       };
       shared = {
