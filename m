From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Tue, 28 Jan 2025 23:30:01 +0000
Message-ID: <372510.c2620266206@nixpkgs.nixlore.dev>
In-Reply-To: <372510@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#issuecomment-2620266206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372510`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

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
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  :white_check_mark: 6 packages built:

- multiqc
- multiqc.dist
- python312Packages.spectra
- python312Packages.spectra.dist
- python313Packages.spectra
- python313Packages.spectra.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 6 packages built:

- multiqc
- multiqc.dist
- python312Packages.spectra
- python312Packages.spectra.dist
- python313Packages.spectra
- python313Packages.spectra.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- multiqc
- multiqc.dist

  :white_check_mark: 4 packages built:

- python312Packages.spectra
- python312Packages.spectra.dist
- python313Packages.spectra
- python313Packages.spectra.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- multiqc
- multiqc.dist

  :white_check_mark: 4 packages built:

- python312Packages.spectra
- python312Packages.spectra.dist
- python313Packages.spectra
- python313Packages.spectra.dist
