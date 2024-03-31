From: "qoijjj" <129108030+qoijjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: add required quotes
Date: Sun, 31 Mar 2024 07:47:57 +0000
Message-ID: <300438.patch.64ee25ef8c79@nixpkgs.nixlore.dev>
In-Reply-To: <300438@nixpkgs.nixlore.dev>
References: <300438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300438/commits/64ee25ef8c79d462ba2f609121d693135c663ad9
X-GitHub-Login: RoyalOughtness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 951a95b8bd6c..674382aead6f 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -52,17 +52,17 @@ with lib;
     "debugfs=off"
 
     # Disable vsyscall as it is both obsolete and enables an ROP attack vector
-    vsyscall=none
+    "vsyscall=none"
 
     # Enable kernel stack offset randomization
-    randomize_kstack_offset=on
+    "randomize_kstack_offset=on"
 
     # enable iommu
-    iommu=force
-    intel_iommu=on
-    amd_iommu=force_isolation
-    iommu.passthrough=0
-    iommu.strict=1
+    "iommu=force"
+    "intel_iommu=on"
+    "amd_iommu=force_isolation"
+    "iommu.passthrough=0"
+    "iommu.strict=1"
   ];
 
   boot.blacklistedKernelModules = [
