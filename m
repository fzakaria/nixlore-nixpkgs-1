From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] qemu: add patches for CVE-2024-3446, CVE-2024-3447, CVE-2024-3567
Date: Mon, 29 Apr 2024 17:43:34 +0000
Message-ID: <307248.r2029158221@nixpkgs.nixlore.dev>
In-Reply-To: <307248@nixpkgs.nixlore.dev>
References: <307248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307248#pullrequestreview-2029158221
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good to me, `nixpkgs-review` happy on Linux aarch64. I played a bit with it but it would be nice if a more experienced qemu user/package maintainer could take a look.

Result of `nixpkgs-review pr 307248` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- guestfs-tools
- qemu_xen
- qemu_xen-light
- qemu_xen-light.ga
- qemu_xen.ga
- qemu_xen_4_15
- qemu_xen_4_15-light
- qemu_xen_4_15-light.ga
- qemu_xen_4_15.ga
- solo5
- solo5.debug

  38 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- gnome.gnome-boxes
- incus
- libguestfs
- lima
- lima-bin
- lxd
- mkosi-full
- mkosi-full.dist
- out-of-tree
- python310Packages.cot
- python310Packages.cot.dist
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- qemu
- qemu-utils
- qemu.ga
- qemu_full
- qemu_full.ga
- qemu_kvm
- qemu_kvm.ga
- qemu_test
- qemu_test.ga
- qtemu
- vagrant
- zpool-auto-expand-partitions

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
