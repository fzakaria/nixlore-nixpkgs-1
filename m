From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Document nixos/modules/profiles/nix-builder-vm.nix
Date: Tue, 08 Oct 2024 08:50:47 +0000
Message-ID: <347255.patch.468782052445@nixpkgs.nixlore.dev>
In-Reply-To: <347255@nixpkgs.nixlore.dev>
References: <347255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347255/commits/4687820524450e9ef6ad896cdf5c1fe7c29539bd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/nix-builder-vm.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 08b2fce40011..00768b1297ba 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -1,3 +1,11 @@
+/*
+  This profile uses NixOS to create a remote builder VM to build Linux packages,
+  which can be used to build packages for Linux on other operating systems;
+  primarily macOS.
+
+  It contains both the relevant guest settings as well as an installer script
+  that manages it as a QEMU virtual machine on the host.
+ */
 { config, lib, options, ... }:
 
 let
