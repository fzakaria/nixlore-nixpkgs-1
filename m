From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Wed, 09 Apr 2025 09:31:47 +0000
Message-ID: <391562.c2789003355@nixpkgs.nixlore.dev>
In-Reply-To: <391562@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#issuecomment-2789003355
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against latest staging (with s/bin/out in the sysusers.d directory)

x86_64:

```
$ file -L ./result-bin/bin/mount; ./result-bin/bin/mount --version
./result-bin/bin/mount: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/vpijvmdq9n06cdma3mjskn17kc5gkavz-glibc-2.40-66/lib/ld-linux-x86-64.so.2, BuildID[sha1]=a30b6163468bd612382181e7a3a04ed5d314c0f4, for GNU/Linux 3.10.0, not stripped
mount from util-linux 2.41 (libmount 2.41.0: btrfs, namespaces, idmapping, fd-based-mount, statmount, statx, assert, debug)
```

aarch64:

```
file -L ./result-bin/bin/mount; ./result-bin/bin/mount --version
./result-bin/bin/mount: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/g61cly0p8hi4gjbiiqxqfii97pdmyqai-glibc-2.40-66/lib/ld-linux-aarch64.so.1, BuildID[sha1]=f58e57af2d6891ce204f01170bfb9fd8d8e68fec, for GNU/Linux 3.10.0, not stripped
mount from util-linux 2.41 (libmount 2.41.0: btrfs, namespaces, idmapping, fd-based-mount, statmount, statx, assert, debug)
```
