From: "Leonardo Taglialegne" <cmt.miniBill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/installing-pxe: fix formatting
Date: Mon, 30 Jun 2025 13:03:07 +0000
Message-ID: <421239.patch.48bc90c3a87e@nixpkgs.nixlore.dev>
In-Reply-To: <421239@nixpkgs.nixlore.dev>
References: <421239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421239/commits/48bc90c3a87e23a5cddcb2d22e1fb8cfe1e43c79
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-pxe.section.md | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-pxe.section.md b/nixos/doc/manual/installation/installing-pxe.section.md
index c1cad99d39f3..fe73c3779183 100644
--- a/nixos/doc/manual/installation/installing-pxe.section.md
+++ b/nixos/doc/manual/installation/installing-pxe.section.md
@@ -12,10 +12,11 @@ you can run:
 nix-build -A netboot.x86_64-linux '<nixpkgs/nixos/release.nix>'
 ```
 
-This will create a `result` directory containing: \* `bzImage` -- the
-Linux kernel \* `initrd` -- the initrd file \* `netboot.ipxe` -- an
-example ipxe script demonstrating the appropriate kernel command line
-arguments for this image
+This will create a `result` directory containing:
+
+* `bzImage` -- the Linux kernel
+* `initrd` -- the initrd file
+* `netboot.ipxe` -- an example ipxe script demonstrating the appropriate kernel command line arguments for this image
 
 If you're using plain PXE, configure your boot loader to use the
 `bzImage` and `initrd` files and have it provide the same kernel command
