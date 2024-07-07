From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build
Date: Sun, 07 Jul 2024 14:20:28 +0000
Message-ID: <325059.c2212467090@nixpkgs.nixlore.dev>
In-Reply-To: <325059@nixpkgs.nixlore.dev>
References: <325059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2212467090
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325059` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- edk2
- edk2-uefi-shell
- lxd-lts
- multipass
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- samba4Full
- samba4Full.dev
- samba4Full.man

~~Note: Build is only good because of `edk2` cherry-pick!~~
~~#325267 should be merged first (after review). And this should be re-based then.~~
