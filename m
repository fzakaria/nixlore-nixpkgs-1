From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: don't depend on qemu_full
Date: Mon, 06 Jan 2025 11:12:43 +0000
Message-ID: <371395.patch.f9210b5fb1fa@nixpkgs.nixlore.dev>
In-Reply-To: <371395@nixpkgs.nixlore.dev>
References: <371395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371395/commits/f9210b5fb1fafd918d56a33065aa177c3509c67e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The venn diagram of quickemu users and ceph users is two non-overlapping circles.
---
 pkgs/by-name/qu/quickemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index cfd3838c9c51..8865cab28b3f 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -13,7 +13,7 @@
   pciutils,
   procps,
   python3,
-  qemu_full,
+  qemu,
   socat,
   spice-gtk,
   swtpm,
@@ -40,7 +40,7 @@ let
       pciutils
       procps
       python3
-      qemu_full
+      qemu
       socat
       swtpm
       util-linux
