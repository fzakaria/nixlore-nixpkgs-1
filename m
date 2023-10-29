From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] partition-manager: use systemd instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:28 +0000
Message-ID: <264163.patch.3fde2707926d@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/3fde2707926d44a304bc9099c947c9b0e8cf0079
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/partition-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
index 6fdc0e32bea6..8adc898ffb68 100644
--- a/pkgs/tools/misc/partition-manager/default.nix
+++ b/pkgs/tools/misc/partition-manager/default.nix
@@ -13,7 +13,7 @@
 , lvm2
 , mdadm
 , smartmontools
-, systemdMinimal
+, systemd
 , util-linux
 , btrfs-progs
 , dosfstools
@@ -42,7 +42,7 @@ let
     lvm2
     mdadm
     smartmontools
-    systemdMinimal
+    systemd
     util-linux
 
     btrfs-progs
