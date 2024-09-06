From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/all-hardware: add virtio_iommu module for vIOMMU support
Date: Fri, 06 Sep 2024 13:20:15 +0000
Message-ID: <340091.patch.049677b8d314@nixpkgs.nixlore.dev>
In-Reply-To: <340091@nixpkgs.nixlore.dev>
References: <340091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340091/commits/049677b8d3140d294984048a4cc6a33522bd9534
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required for booting, see https://github.com/NixOS/nixpkgs/issues/340086
---
 nixos/modules/hardware/all-hardware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index bf02c74c879c..39a5f17409ca 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -99,6 +99,7 @@ in
       "virtio_scsi"
       "virtio_balloon"
       "virtio_console"
+      "virtio_iommu"
 
       # VMware support.
       "mptspi"
