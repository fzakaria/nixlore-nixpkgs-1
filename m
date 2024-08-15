From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.4 -> 4.1.5
Date: Thu, 15 Aug 2024 06:58:25 +0000
Message-ID: <334789.c2290780255@nixpkgs.nixlore.dev>
In-Reply-To: <334789@nixpkgs.nixlore.dev>
References: <334789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334789#issuecomment-2290780255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cowsay image test fails:

```
Formatting '/nix/store/skw5fyi38ffmyd3d9ldfzxnwnvkvwcvw-singularity-image-hello-cowsay.sif/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
SeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD0CF0+3EF30CF0 CA00
Press Ctrl-B to configure iPXE (PCI 00:03.0)...^M                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... oloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/6mzjax96z2las395bknnb44fvb49rvvr-vm-run-stage2)
mke2fs 1.47.1 (20-May-2024)
Discarding device blocks: done                            
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: dbf04d7b-f190-42ea-847e-58cd77bda13c
Superblock backups stored on blocks: 
        32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done

WARNING: Unable to get key server client configuration: error making request to server: Get "https://cloud.sylabs.io/assets/config/config.prod.json": dial tcp: lookup cloud.sylabs.io on [::1]:53: read udp [::1]:34930->[::1]:53: read: connection refused
INFO:    Starting build...
INFO:    Extracting local image...
INFO:    Inserting Singularity configuration...
FATAL:   While performing build: packer failed to pack: while inserting base environment: build: failed to make environment files: chmod /tmp/disk/build-temp-577913542/rootfs/.singularity.d/runscript: operation not permitted
[    4.385199] reboot: Power down
```
