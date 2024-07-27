From: "illode" <114271894+illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/zfs: Tweak early import option description
Date: Sat, 27 Jul 2024 00:48:50 +0000
Message-ID: <330302.patch.a56529f58b4a@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302/commits/a56529f58b4a800ed2f983fad18eee075b366b28
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Will Fancher <elvishjerricco@gmail.com>
---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 1107ecbccc34..4d69df52e856 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -231,7 +231,7 @@ in
           automatically imported based on NixOS's {option}`fileSystems` options.
 
           This option is needed when encrypted pools will be unlocked over SSH as the
-          SSH server in {option}`boot.initrd.network.ssh` only runs during stage 1.
+          SSH server during stage 2 does not start until after file systems are mounted.
         '';
       };
     };
