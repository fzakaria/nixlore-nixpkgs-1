From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Thu, 02 Jan 2025 13:12:10 +0000
Message-ID: <369729.c2567755548@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2567755548
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are your drivers from the same Nixpkgs revision as the package?

Hi, @Atemu
Im in 24.11 Stable and im build in master of nixpkgs.
So im using : mesa-24.2.6
And im building with : mesa-24.3.2

Best Regards

```
ldd ./result/bin/orca-slicer
	linux-vdso.so.1 (0x00007fe146521000)
	libudev.so.1 => /nix/store/lji0hh2w2rv6q9mal3vpxbg413d57vfd-systemd-256.8/lib/libudev.so.1 (0x00007fe1464c1000)
	libboost_log.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_log.so.1.86.0 (0x00007fe1463de000)
	libboost_log_setup.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_log_setup.so.1.86.0 (0x00007fe1462e5000)
	libc.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6 (0x00007fe146000000)
	libcap.so.2 => /nix/store/6qbrzgjjhgwprggaflf33p5c9bxcz1k0-libcap-2.70-lib/lib/libcap.so.2 (0x00007fe1462d6000)
	/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007fe146523000)
	libboost_filesystem.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_filesystem.so.1.86.0 (0x00007fe1462aa000)
	libboost_thread.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_thread.so.1.86.0 (0x00007fe146289000)
	libboost_atomic.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_atomic.so.1.86.0 (0x00007fe14627f000)
	libboost_chrono.so.1.86.0 => /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0/lib/libboost_chrono.so.1.86.0 (0x00007fe146274000)
	librt.so.1 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/librt.so.1 (0x00007fe14626d000)
	libstdc++.so.6 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libstdc++.so.6 (0x00007fe145c00000)
	libm.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libm.so.6 (0x00007fe145f17000)
	libgcc_s.so.1 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libgcc_s.so.1 (0x00007fe14623f000)
	libpthread.so.0 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libpthread.so.0 (0x00007fe14623a000)
```
