From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: add patches for GCC 14 and Boost 1.86
Date: Thu, 02 Jan 2025 21:17:48 +0000
Message-ID: <370304.c2568389662@nixpkgs.nixlore.dev>
In-Reply-To: <370304@nixpkgs.nixlore.dev>
References: <370304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370304#issuecomment-2568389662
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370304`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache

  :white_check_mark: 15 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- quickemu
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

The failure is pre‐existing.
