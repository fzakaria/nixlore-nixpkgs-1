From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/module-list: keep them sorted
Date: Fri, 02 May 2025 17:50:20 +0000
Message-ID: <403696.patch.45be58d14773@nixpkgs.nixlore.dev>
In-Reply-To: <403696@nixpkgs.nixlore.dev>
References: <403696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403696/commits/45be58d14773de8113ea189d702df09eee7b56dd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 74ebccefa685..06a9a7192e5f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1,4 +1,5 @@
 [
+  # keep-sorted start case=no numeric=yes
   ./config/appstream.nix
   ./config/console.nix
   ./config/debug-info.nix
@@ -1878,6 +1879,7 @@
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/xen-dom0.nix
+  # keep-sorted end
   {
     documentation.nixos.extraModules = [
       ./virtualisation/qemu-vm.nix
