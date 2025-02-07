From: "therainisme" <therainisme@qq.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_systemd:_fix_typo_in_boot.kernelParams_(hierachy_?= =?utf-8?q?=E2=86=92_hierarchy)?=
Date: Fri, 07 Feb 2025 06:49:52 +0000
Message-ID: <380013.patch.917b4eab9ca7@nixpkgs.nixlore.dev>
In-Reply-To: <380013@nixpkgs.nixlore.dev>
References: <380013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380013/commits/917b4eab9ca7fa612661013d9ef51c84d8670542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a12b8d03dafe1c07f86ea0f83fc4ed0dacee283)
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9260bc22b13e..65b7f638114c 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -717,7 +717,7 @@ in
       (mkRemovedOptionModule [ "systemd" "generator-packages" ] "Use systemd.packages instead.")
       (mkRemovedOptionModule ["systemd" "enableUnifiedCgroupHierarchy"] ''
           In 256 support for cgroup v1 ('legacy' and 'hybrid' hierarchies) is now considered obsolete and systemd by default will refuse to boot under it.
-          To forcibly reenable cgroup v1 support, you can set boot.kernelParams = [ "systemd.unified_cgroup_hierachy=0" "SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1" ].
+          To forcibly reenable cgroup v1 support, you can set boot.kernelParams = [ "systemd.unified_cgroup_hierarchy=0" "SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1" ].
           NixOS does not officially support this configuration and might cause your system to be unbootable in future versions. You are on your own.
       '')
     ];
