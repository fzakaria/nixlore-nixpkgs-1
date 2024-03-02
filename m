From: =?utf-8?q?Attila_Ol=C3=A1h?= <attilaolah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing closing parens.
Date: Sat, 02 Mar 2024 11:41:38 +0000
Message-ID: <292773.patch.ac4441fabd4d@nixpkgs.nixlore.dev>
In-Reply-To: <292773@nixpkgs.nixlore.dev>
References: <292773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292773/commits/ac4441fabd4d276ba43e1f6aa110f3b803ba7a57
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://xkcd.com/859
---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index e72a1e37759e..191b46271194 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -105,7 +105,7 @@ let
         type = types.bool;
         description = lib.mdDoc ''
           If the device does not currently contain a filesystem (as
-          determined by {command}`blkid`, then automatically
+          determined by {command}`blkid`), then automatically
           format it with the filesystem type specified in
           {option}`fsType`.  Use with caution.
         '';
