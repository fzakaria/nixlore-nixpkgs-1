From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build
Date: Sun, 07 Jul 2024 13:39:20 +0000
Message-ID: <325059.c2212454476@nixpkgs.nixlore.dev>
In-Reply-To: <325059@nixpkgs.nixlore.dev>
References: <325059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2212454476
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325059` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- quickemu
- quickgui

  13 packages built:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- qemu_full
- qemu_full.debug
- qemu_full.ga
- samba4Full
- samba4Full.dev
- samba4Full.man

![image](https://github.com/NixOS/nixpkgs/assets/5861043/a0b8c044-5f28-4c71-8962-799aaca3f8c7)

`edk2` hash mismatch exist in `master`:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/c80326df-18e1-41eb-9d47-a3dc5234133d)

Possible source of problem: https://github.com/NixOS/nixpkgs/pull/321143#issuecomment-2212458679
