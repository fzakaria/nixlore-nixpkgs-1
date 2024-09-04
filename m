From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Wed, 04 Sep 2024 05:44:29 +0000
Message-ID: <314313.c2327968969@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2327968969
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
execve("/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/bin/xmake", ["xmake", "create", "-lc"], 0x7ffde513aac0 /* 222 vars */) = 0
brk(NULL)                               = 0x25c5b000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a9744000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/", {st_mode=S_IFDIR|0555, st_size=70, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/", {st_mode=S_IFDIR|0555, st_size=98, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/", {st_mode=S_IFDIR|0555, st_size=108, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/", {st_mode=S_IFDIR|0555, st_size=592, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/", {st_mode=S_IFDIR|0555, st_size=186, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/", {st_mode=S_IFDIR|0555, st_size=1140, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v4/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v4/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v3/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v2/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffedd0a97f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=46952, ...}) = 0
mmap(NULL, 41032, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a9739000
mmap(0x7f79a973c000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x3000) = 0x7f79a973c000
mmap(0x7f79a973f000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x6000) = 0x7f79a973f000
mmap(0x7f79a9741000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x7000) = 0x7f79a9741000
mmap(0x7f79a9743000, 72, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f79a9743000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libsv.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libsv.so.1", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=30208, ...}) = 0
mmap(NULL, 28688, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a9731000
mmap(0x7f79a9733000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x2000) = 0x7f79a9733000
mmap(0x7f79a9736000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x5000) = 0x7f79a9736000
mmap(0x7f79a9737000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x5000) = 0x7f79a9737000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=414592, ...}) = 0
mmap(NULL, 367312, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a96d7000
mmap(0x7f79a96ef000, 188416, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x18000) = 0x7f79a96ef000
mmap(0x7f79a971d000, 40960, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x46000) = 0x7f79a971d000
mmap(0x7f79a9727000, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x50000) = 0x7f79a9727000
mmap(0x7f79a9730000, 2768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f79a9730000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=16536, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a96d2000
mmap(0x7f79a96d3000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x1000) = 0x7f79a96d3000
mmap(0x7f79a96d4000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x2000) = 0x7f79a96d4000
mmap(0x7f79a96d5000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x2000) = 0x7f79a96d5000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a96d0000
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a96cb000
mmap(0x7f79a96cc000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x1000) = 0x7f79a96cc000
mmap(0x7f79a96cd000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x2000) = 0x7f79a96cd000
mmap(0x7f79a96ce000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x2000) = 0x7f79a96ce000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=235760, ...}) = 0
mmap(NULL, 229392, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a9692000
mmap(0x7f79a9695000, 200704, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x3000) = 0x7f79a9695000
mmap(0x7f79a96c6000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x34000) = 0x7f79a96c6000
mmap(0x7f79a96c9000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x36000) = 0x7f79a96c9000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/liblua.so.5.4", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/liblua.so.5.4", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/liblua.so.5.4", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=315904, ...}) = 0
mmap(NULL, 286736, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a964b000
mmap(0x7f79a9653000, 188416, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x8000) = 0x7f79a9653000
mmap(0x7f79a9681000, 57344, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x36000) = 0x7f79a9681000
mmap(0x7f79a968f000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x43000) = 0x7f79a968f000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=525752, ...}) = 0
mmap(NULL, 482488, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a95d5000
mmap(0x7f79a95ec000, 270336, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x17000) = 0x7f79a95ec000
mmap(0x7f79a962e000, 98304, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x59000) = 0x7f79a962e000
mmap(0x7f79a9646000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x71000) = 0x7f79a9646000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=3102016, ...}) = 0
mmap(NULL, 2494592, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a9200000
mmap(0x7f79a92a4000, 1175552, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0xa4000) = 0x7f79a92a4000
mmap(0x7f79a93c3000, 577536, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x1c3000) = 0x7f79a93c3000
mmap(0x7f79a9450000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x250000) = 0x7f79a9450000
mmap(0x7f79a945e000, 12416, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f79a945e000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0555, st_size=1019304, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a95d3000
mmap(NULL, 938008, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a94ed000
mmap(0x7f79a94fd000, 499712, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x10000) = 0x7f79a94fd000
mmap(0x7f79a9577000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x8a000) = 0x7f79a9577000
mmap(0x7f79a95d1000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0xe3000) = 0x7f79a95d1000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20\243\2\0\0\0\0\0"..., 832) = 832
pread64(7, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
fstat(7, {st_mode=S_IFREG|0555, st_size=2326560, ...}) = 0
pread64(7, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 2059664, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a9009000
mmap(0x7f79a9031000, 1466368, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x28000) = 0x7f79a9031000
mmap(0x7f79a9197000, 352256, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x18e000) = 0x7f79a9197000
mmap(0x7f79a91ed000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x1e3000) = 0x7f79a91ed000
mmap(0x7f79a91f3000, 52624, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f79a91f3000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/qrb6p7pdgq9mr71z29cxgddwn42p3wl2-lz4-1.9.4-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qvdihsq2wcn9xwpbgvvm9jsyvqx6rkp5-xmake-core-sv-1.1/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yj0ksrccykkg7rpq5g7hwgan9j6mm39n-lua-5.4.6/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pblnj1749yp6wz28spkg0p774v0asfp0-readline-8.2p10/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 7
read(7, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(7, {st_mode=S_IFREG|0444, st_size=158840, ...}) = 0
mmap(NULL, 147944, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 7, 0) = 0x7f79a94c8000
mmap(0x7f79a94cc000, 110592, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x4000) = 0x7f79a94cc000
mmap(0x7f79a94e7000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x1f000) = 0x7f79a94e7000
mmap(0x7f79a94eb000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x22000) = 0x7f79a94eb000
close(7)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a94c6000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a94c3000
arch_prctl(ARCH_SET_FS, 0x7f79a94c3740) = 0
set_tid_address(0x7f79a94c3a10)         = 887346
set_robust_list(0x7f79a94c3a20, 24)     = 0
rseq(0x7f79a94c4060, 0x20, 0, 0x53053053) = 0
mprotect(0x7f79a91ed000, 16384, PROT_READ) = 0
mprotect(0x7f79a94eb000, 4096, PROT_READ) = 0
mprotect(0x7f79a95d1000, 4096, PROT_READ) = 0
mprotect(0x7f79a9450000, 53248, PROT_READ) = 0
mprotect(0x7f79a9646000, 16384, PROT_READ) = 0
mprotect(0x7f79a96ce000, 4096, PROT_READ) = 0
mprotect(0x7f79a9727000, 12288, PROT_READ) = 0
mprotect(0x7f79a968f000, 8192, PROT_READ) = 0
mprotect(0x7f79a96c9000, 4096, PROT_READ) = 0
mprotect(0x7f79a96d5000, 4096, PROT_READ) = 0
mprotect(0x7f79a9737000, 4096, PROT_READ) = 0
mprotect(0x7f79a9741000, 4096, PROT_READ) = 0
mprotect(0x468000, 8192, PROT_READ)     = 0
mprotect(0x7f79a9780000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
futex(0x7f79a945e6bc, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getrandom("\x0f\x95\x50\x4b\x71\x02\x8e\xf3", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x25c5b000
brk(0x25c7c000)                         = 0x25c7c000
rt_sigaction(SIGPIPE, {sa_handler=SIG_IGN, sa_mask=[PIPE], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f79a90495c0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
access("/etc/resolv.conf", F_OK)        = 0
openat(AT_FDCWD, "/etc/resolv.conf", O_RDONLY|O_NONBLOCK) = 7
read(7, "# v2rayA DNS hijack\nnameserver 1"..., 16384) = 66
fstat(7, {st_mode=S_IFREG|0644, st_size=66, ...}) = 0
fstat(7, {st_mode=S_IFREG|0644, st_size=66, ...}) = 0
openat(AT_FDCWD, "/sys/devices/system/cpu/online", O_RDONLY|O_CLOEXEC) = 8
read(8, "0-7\n", 1024)                  = 4
close(8)                                = 0
fstat(7, {st_mode=S_IFREG|0644, st_size=66, ...}) = 0
read(7, "", 16384)                      = 0
fstat(7, {st_mode=S_IFREG|0644, st_size=66, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3061520, ...}) = 0
mmap(NULL, 3061520, PROT_READ, MAP_PRIVATE, 7, 0) = 0x7f79a8c00000
close(7)                                = 0
getcwd("/dev/shm", 4095)                = 9
readlink("/proc/self/exe", "/nix/store/hhsrvjpljhnnhi2x6pznl"..., 4096) = 65
readlink("/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/bin/xmake", 0x7ffedd0a7588, 4096) = -1 EINVAL (Invalid argument)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/bin/core/_xmake_main.lua", 0x7ffedd0a4420, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/_xmake_main.lua", {st_mode=S_IFREG|0444, st_size=4868, ...}, AT_SYMLINK_NOFOLLOW) = 0
access("/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/_xmake_main.lua", F_OK) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/_xmake_main.lua", O_RDONLY) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4868, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 4096) = 4096
read(7, "me == mtime then\n            ret"..., 4096) = 772
read(7, "", 4096)                       = 0
brk(0x25c9d000)                         = 0x25c9d000
close(7)                                = 0
getcwd("/dev/shm", 4095)                = 9
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/main.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=10717, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 10717
fstat(7, {st_mode=S_IFREG|0444, st_size=10717, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=10717, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/compat/env.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
read(7, "-- (c) 2012 David Manura.  Licen"..., 16384) = 3916
fstat(7, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/os.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
read(7, "irectory %s, not found this dire"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
read(7, "         local file = os.find(tm"..., 16384) = 7536
brk(0x25cc7000)                         = 0x25cc7000
brk(0x25cbf000)                         = 0x25cbf000
fstat(7, {st_mode=S_IFREG|0444, st_size=40304, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/io.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=18511, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=18511, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=18511, ...}) = 0
read(7, "nd\n            table.insert(newd"..., 16384) = 2127
fstat(7, {st_mode=S_IFREG|0444, st_size=18511, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/path.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=11287, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 11287
fstat(7, {st_mode=S_IFREG|0444, st_size=11287, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=11287, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/string.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=13810, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 13810
fstat(7, {st_mode=S_IFREG|0444, st_size=13810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=13810, ...}) = 0
brk(0x25ce2000)                         = 0x25ce2000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/deprecated.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1228, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1228
fstat(7, {st_mode=S_IFREG|0444, st_size=1228, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/serialize.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=14339, ...}) = 0
read(7, "\n--!A cross-platform build utili"..., 16384) = 14339
fstat(7, {st_mode=S_IFREG|0444, st_size=14339, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=14339, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/math.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1663, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1663
fstat(7, {st_mode=S_IFREG|0444, st_size=1663, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/table.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=14899, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 14899
fstat(7, {st_mode=S_IFREG|0444, st_size=14899, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=14899, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/hashset.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4579, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4579
fstat(7, {st_mode=S_IFREG|0444, st_size=4579, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/todisplay.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=7365, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 7365
fstat(7, {st_mode=S_IFREG|0444, st_size=7365, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/colors.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=10320, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 10320
fstat(7, {st_mode=S_IFREG|0444, st_size=10320, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=10320, ...}) = 0
brk(0x25d03000)                         = 0x25d03000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/emoji.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
read(7, "\220\360\237\217\275\",strawberry=\"\360\237\215\223\",[\"non-p"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
read(7, "i\n", 16384)                   = 2
fstat(7, {st_mode=S_IFREG|0444, st_size=32770, ...}) = 0
close(7)                                = 0
brk(0x25d29000)                         = 0x25d29000
brk(0x25d55000)                         = 0x25d55000
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/bit.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 788
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/compat/bit.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1524, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1524
fstat(7, {st_mode=S_IFREG|0444, st_size=1524, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/log.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3226, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3226
fstat(7, {st_mode=S_IFREG|0444, st_size=3226, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/utils.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9184, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 9184
fstat(7, {st_mode=S_IFREG|0444, st_size=9184, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9184, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/option.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=24106, ...}) = 0
brk(0x25d79000)                         = 0x25d79000
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=24106, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=24106, ...}) = 0
read(7, "rrow()\n\n        -- make task cat"..., 16384) = 7722
fstat(7, {st_mode=S_IFREG|0444, st_size=24106, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/cli.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4492, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4492
fstat(7, {st_mode=S_IFREG|0444, st_size=4492, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/tty.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=12840, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 12840
fstat(7, {st_mode=S_IFREG|0444, st_size=12840, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=12840, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/text.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=14585, ...}) = 0
brk(0x25d9a000)                         = 0x25d9a000
read(7, "--!A cross-platform build utilit"..., 16384) = 14585
fstat(7, {st_mode=S_IFREG|0444, st_size=14585, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=14585, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/dump.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9942, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 9942
fstat(7, {st_mode=S_IFREG|0444, st_size=9942, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9942, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/process.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=7363, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 7363
fstat(7, {st_mode=S_IFREG|0444, st_size=7363, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/coroutine.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1625, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1625
fstat(7, {st_mode=S_IFREG|0444, st_size=1625, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/scheduler.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
read(7, "n\n                    return sel"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
read(7, " timeout tasks and trigger them\n"..., 16384) = 243
fstat(7, {st_mode=S_IFREG|0444, st_size=33011, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/poller.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4469, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4469
fstat(7, {st_mode=S_IFREG|0444, st_size=4469, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/timer.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3781, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3781
fstat(7, {st_mode=S_IFREG|0444, st_size=3781, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/heap.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4128, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4128
fstat(7, {st_mode=S_IFREG|0444, st_size=4128, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/object.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2294, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2294
fstat(7, {st_mode=S_IFREG|0444, st_size=2294, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/global.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4648, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4648
fstat(7, {st_mode=S_IFREG|0444, st_size=4648, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/privilege.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2381, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2381
fstat(7, {st_mode=S_IFREG|0444, st_size=2381, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/task.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=15071, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 15071
fstat(7, {st_mode=S_IFREG|0444, st_size=15071, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=15071, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/interpreter.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
read(7, " the root scope info of the give"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
read(7, "\n            scopes._CURRENT_KIN"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
read(7, "dd_gcflags\"\n--      ,   \"option."..., 16384) = 13191
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=62343, ...}) = 0
brk(0x25dc0000)                         = 0x25dc0000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/scopeinfo.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=22543, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=22543, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=22543, ...}) = 0
read(7, "set_\" .. api_type]\n            i"..., 16384) = 6159
fstat(7, {st_mode=S_IFREG|0444, st_size=22543, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/sandbox.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9183, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 9183
fstat(7, {st_mode=S_IFREG|0444, st_size=9183, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9183, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/config.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9246, ...}) = 0
brk(0x25de1000)                         = 0x25de1000
read(7, "--!A cross-platform build utilit"..., 16384) = 9246
fstat(7, {st_mode=S_IFREG|0444, st_size=9246, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9246, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/private/is_cross.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1624, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1624
fstat(7, {st_mode=S_IFREG|0444, st_size=1624, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/os.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 13650
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1724, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1724
fstat(7, {st_mode=S_IFREG|0444, st_size=1724, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/semver.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=5632, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 5632
fstat(7, {st_mode=S_IFREG|0444, st_size=5632, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vformat.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 788
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/string.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1911, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1911
fstat(7, {st_mode=S_IFREG|0444, st_size=1911, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/theme/theme.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4293, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4293
fstat(7, {st_mode=S_IFREG|0444, st_size=4293, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/project.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
read(7, " first\n        local name = alia"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
read(7, "d\n\n-- get project rules\nfunction"..., 16384) = 8756
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=41524, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/private/instance_deps.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4321, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4321
fstat(7, {st_mode=S_IFREG|0444, st_size=4321, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/cache/memcache.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4004, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4004
fstat(7, {st_mode=S_IFREG|0444, st_size=4004, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/rule.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=11158, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 11158
fstat(7, {st_mode=S_IFREG|0444, st_size=11158, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=11158, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/private/select_script.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=7452, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 7452
fstat(7, {st_mode=S_IFREG|0444, st_size=7452, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/sandbox/module.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=21474, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=21474, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=21474, ...}) = 0
read(7, ")\n-- => core\n-- => core.platform"..., 16384) = 5090
fstat(7, {st_mode=S_IFREG|0444, st_size=21474, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/hash.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3095, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3095
fstat(7, {st_mode=S_IFREG|0444, st_size=3095, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/bytes.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=19054, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=19054, ...}) = 0
brk(0x25e05000)                         = 0x25e05000
brk(0x25e03000)                         = 0x25e03000
fstat(7, {st_mode=S_IFREG|0444, st_size=19054, ...}) = 0
read(7, "nction _instance:s32be(offset)\n "..., 16384) = 2670
fstat(7, {st_mode=S_IFREG|0444, st_size=19054, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/libc.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3492, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3492
fstat(7, {st_mode=S_IFREG|0444, st_size=3492, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/raise.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/target.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, "seif source:startswith(\"package:"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, "n soname\nend\n\n-- get the target "..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, "   if suffixname then\n          "..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
brk(0x25e32000)                         = 0x25e32000
brk(0x25e24000)                         = 0x25e24000
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, ")\n    opt = opt or {}\n    local "..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
read(7, "g(self:toolchains(), name, {cach"..., 16384) = 13890
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=95810, ...}) = 0
close(7)                                = 0
brk(0x25e4a000)                         = 0x25e4a000
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/private/match_copyfiles.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=5326, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 5326
fstat(7, {st_mode=S_IFREG|0444, st_size=5326, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/option.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=19917, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=19917, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=19917, ...}) = 0
read(7, "   self:get(\"csnippets\") or self"..., 16384) = 3533
fstat(7, {st_mode=S_IFREG|0444, st_size=19917, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/cache/localcache.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=5392, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 5392
fstat(7, {st_mode=S_IFREG|0444, st_size=5392, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/tool/linker.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=10612, ...}) = 0
brk(0x25e6c000)                         = 0x25e6c000
read(7, "--!A cross-platform build utilit"..., 16384) = 10612
fstat(7, {st_mode=S_IFREG|0444, st_size=10612, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=10612, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/profiler.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=8114, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 8114
fstat(7, {st_mode=S_IFREG|0444, st_size=8114, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/language/language.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=17538, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=17538, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=17538, ...}) = 0
read(7, "\n                targetkinds[tar"..., 16384) = 1154
fstat(7, {st_mode=S_IFREG|0444, st_size=17538, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/platform/platform.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=16370, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16370
fstat(7, {st_mode=S_IFREG|0444, st_size=16370, ...}) = 0
brk(0x25e90000)                         = 0x25e90000
brk(0x25e8e000)                         = 0x25e8e000
fstat(7, {st_mode=S_IFREG|0444, st_size=16370, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/tool/toolchain.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=25215, ...}) = 0
read(7, "--!A cross-toolchain build utili"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=25215, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=25215, ...}) = 0
read(7, ")\n\n    -- save interpreter\n    t"..., 16384) = 8831
fstat(7, {st_mode=S_IFREG|0444, st_size=25215, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=25215, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/base/scheduler.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3925, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3925
fstat(7, {st_mode=S_IFREG|0444, st_size=3925, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/tool/tool.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9574, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 9574
fstat(7, {st_mode=S_IFREG|0444, st_size=9574, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9574, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=803, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 803
fstat(7, {st_mode=S_IFREG|0444, st_size=803, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/tool/builder.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=27302, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=27302, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=27302, ...}) = 0
read(7, "nd\n        end\n        if #linko"..., 16384) = 10918
fstat(7, {st_mode=S_IFREG|0444, st_size=27302, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=27302, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/graph.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=6890, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 6890
fstat(7, {st_mode=S_IFREG|0444, st_size=6890, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/tool/compiler.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=11936, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 11936
fstat(7, {st_mode=S_IFREG|0444, st_size=11936, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=11936, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/policy.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=13825, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 13825
fstat(7, {st_mode=S_IFREG|0444, st_size=13825, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=13825, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/package.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=10113, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 10113
fstat(7, {st_mode=S_IFREG|0444, st_size=10113, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=10113, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/platform/environment.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2461, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2461
fstat(7, {st_mode=S_IFREG|0444, st_size=2461, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/package/package.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, " package?\nfunction _instance:is_"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, "     if path.is_absolute(value) "..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, "table.clone(configs)\n           "..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, "hinfo = self:_fetch_tool({system"..., 16384) = 16384
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
read(7, "instance:has_cxxtypes(types, opt"..., 16384) = 15469
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=97389, ...}) = 0
brk(0x25ec1000)                         = 0x25ec1000
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/platform/menu.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3337, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3337
fstat(7, {st_mode=S_IFREG|0444, st_size=3337, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/package/component.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4032, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4032
fstat(7, {st_mode=S_IFREG|0444, st_size=4032, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/language/menu.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2235, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2235
fstat(7, {st_mode=S_IFREG|0444, st_size=2235, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/deprecated/project.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1490, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1490
fstat(7, {st_mode=S_IFREG|0444, st_size=1490, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/debugger.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1906, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1906
fstat(7, {st_mode=S_IFREG|0444, st_size=1906, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/dev/shm/.xmake", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm/nil/.xmake/linux/x86_64/cache/project", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/.xmake", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm/nil/.xmake/linux/x86_64/cache/project", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=140, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev", {st_mode=S_IFDIR|0755, st_size=3720, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/", {st_mode=S_IFDIR|0755, st_size=134, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=140, ...}, AT_SYMLINK_NOFOLLOW) = 0
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=140, ...}, AT_SYMLINK_NOFOLLOW) = 0
chdir("/dev/shm")                       = 0
newfstatat(AT_FDCWD, "/home/wzy/.xmake/xmake.conf", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/filter.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4958, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4958
fstat(7, {st_mode=S_IFREG|0444, st_size=4958, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/winos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=11674, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 11674
brk(0x25ee3000)                         = 0x25ee3000
fstat(7, {st_mode=S_IFREG|0444, st_size=11674, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=11674, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/*.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/*.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
getuid()                                = 1000
geteuid()                               = 1000
openat(AT_FDCWD, "/etc/localtime", O_RDONLY|O_CLOEXEC) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=561, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=561, ...}) = 0
read(7, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096) = 561
lseek(7, -342, SEEK_CUR)                = 219
read(7, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096) = 342
close(7)                                = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/TMP/.XMAKE1000/240904", 0x7ffedd0a30c0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
fstat(7, {st_mode=S_IFDIR|0555, st_size=408, ...}) = 0
getdents64(7, 0x25ec7e60 /* 23 entries */, 32768) = 728
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/format.lua", {st_mode=S_IFREG|0444, st_size=759, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/getenv.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/ipairs.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_host.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_subhost.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/linuxos.lua", {st_mode=S_IFREG|0444, st_size=1049, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/macos.lua", {st_mode=S_IFREG|0444, st_size=944, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/math.lua", {st_mode=S_IFREG|0444, st_size=773, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/os.lua", {st_mode=S_IFREG|0444, st_size=2317, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/pairs.lua", {st_mode=S_IFREG|0444, st_size=775, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/path.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/print.lua", {st_mode=S_IFREG|0444, st_size=1601, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/printf.lua", {st_mode=S_IFREG|0444, st_size=879, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/string.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/table.lua", {st_mode=S_IFREG|0444, st_size=774, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tonumber.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tostring.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/type.lua", {st_mode=S_IFREG|0444, st_size=745, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/unpack.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/winos.lua", {st_mode=S_IFREG|0444, st_size=1164, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/xmake.lua", {st_mode=S_IFREG|0444, st_size=1081, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(7, 0x25ec7e60 /* 0 entries */, 32768) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/format.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=759, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 759
fstat(7, {st_mode=S_IFREG|0444, st_size=759, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/format.lua", {st_mode=S_IFREG|0444, st_size=759, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/getenv.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/getenv.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/ipairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 778
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/ipairs.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/ipairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1279, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1279
fstat(7, {st_mode=S_IFREG|0444, st_size=1279, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_host.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 772
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_host.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_subhost.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 778
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/is_subhost.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/linuxos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1049, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1049
fstat(7, {st_mode=S_IFREG|0444, st_size=1049, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/linuxos.lua", {st_mode=S_IFREG|0444, st_size=1049, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/linuxos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=6376, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 6376
fstat(7, {st_mode=S_IFREG|0444, st_size=6376, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/macos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=944, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 944
fstat(7, {st_mode=S_IFREG|0444, st_size=944, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/macos.lua", {st_mode=S_IFREG|0444, st_size=944, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/macos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1289, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1289
fstat(7, {st_mode=S_IFREG|0444, st_size=1289, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/math.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=773, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 773
fstat(7, {st_mode=S_IFREG|0444, st_size=773, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/math.lua", {st_mode=S_IFREG|0444, st_size=773, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/math.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 761
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/os.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2317, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2317
fstat(7, {st_mode=S_IFREG|0444, st_size=2317, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/os.lua", {st_mode=S_IFREG|0444, st_size=2317, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/pairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=775, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 775
fstat(7, {st_mode=S_IFREG|0444, st_size=775, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/pairs.lua", {st_mode=S_IFREG|0444, st_size=775, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/pairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1195, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1195
fstat(7, {st_mode=S_IFREG|0444, st_size=1195, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/path.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 772
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/path.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/path.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 761
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/print.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1601, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1601
fstat(7, {st_mode=S_IFREG|0444, st_size=1601, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/print.lua", {st_mode=S_IFREG|0444, st_size=1601, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/try.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3612, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3612
fstat(7, {st_mode=S_IFREG|0444, st_size=3612, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/catch.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=867, ...}) = 0
brk(0x25f05000)                         = 0x25f05000
read(7, "--!A cross-platform build utilit"..., 16384) = 867
fstat(7, {st_mode=S_IFREG|0444, st_size=867, ...}) = 0
close(7)                                = 0
brk(0x25f01000)                         = 0x25f01000
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/printf.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=879, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 879
fstat(7, {st_mode=S_IFREG|0444, st_size=879, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/printf.lua", {st_mode=S_IFREG|0444, st_size=879, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/string.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/string.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/table.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=774, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 774
fstat(7, {st_mode=S_IFREG|0444, st_size=774, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/table.lua", {st_mode=S_IFREG|0444, st_size=774, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/table.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=763, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 763
fstat(7, {st_mode=S_IFREG|0444, st_size=763, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tonumber.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 753
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tonumber.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tostring.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 753
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/tostring.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/type.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=745, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 745
fstat(7, {st_mode=S_IFREG|0444, st_size=745, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/type.lua", {st_mode=S_IFREG|0444, st_size=745, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/unpack.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/unpack.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/winos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1164, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1164
fstat(7, {st_mode=S_IFREG|0444, st_size=1164, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/winos.lua", {st_mode=S_IFREG|0444, st_size=1164, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1081, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1081
fstat(7, {st_mode=S_IFREG|0444, st_size=1081, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter/xmake.lua", {st_mode=S_IFREG|0444, st_size=1081, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3428, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3428
fstat(7, {st_mode=S_IFREG|0444, st_size=3428, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/home/wzy/.xmake/themes/default/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/themes/default/xmake.lua", {st_mode=S_IFREG|0444, st_size=3428, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/home/wzy/.xmake/plugins/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/plugins/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/wzy/.xmake/plugins", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
brk(0x25f22000)                         = 0x25f22000
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
fstat(7, {st_mode=S_IFDIR|0555, st_size=112, ...}) = 0
getdents64(7, 0x25f01490 /* 13 entries */, 32768) = 368
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f09550 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check/main.lua", {st_mode=S_IFREG|0444, st_size=3052, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check/xmake.lua", {st_mode=S_IFREG|0444, st_size=1989, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f09550 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f11710 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen/main.lua", {st_mode=S_IFREG|0444, st_size=3519, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen/xmake.lua", {st_mode=S_IFREG|0444, st_size=1365, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f11710 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format/main.lua", {st_mode=S_IFREG|0444, st_size=6380, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format/xmake.lua", {st_mode=S_IFREG|0444, st_size=2697, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua", {st_mode=S_IFDIR|0555, st_size=48, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=48, ...}) = 0
getdents64(8, 0x25f11710 /* 5 entries */, 32768) = 144
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/main.lua", {st_mode=S_IFREG|0444, st_size=5208, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/scripts", {st_mode=S_IFDIR|0555, st_size=134, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/xmake.lua", {st_mode=S_IFREG|0444, st_size=4410, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro", {st_mode=S_IFDIR|0555, st_size=46, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=46, ...}) = 0
getdents64(8, 0x25f11710 /* 5 entries */, 32768) = 144
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/macros", {st_mode=S_IFDIR|0555, st_size=22, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/main.lua", {st_mode=S_IFREG|0444, st_size=8557, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/xmake.lua", {st_mode=S_IFREG|0444, st_size=4535, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack", {st_mode=S_IFDIR|0555, st_size=250, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=250, ...}) = 0
getdents64(8, 0x25f11710 /* 19 entries */, 32768) = 560
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/archive.lua", {st_mode=S_IFREG|0444, st_size=2221, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/batchcmds.lua", {st_mode=S_IFREG|0444, st_size=22750, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/deb", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/filter.lua", {st_mode=S_IFREG|0444, st_size=3509, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/main.lua", {st_mode=S_IFREG|0444, st_size=3415, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/nsis", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/rpm", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/runself", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/srctargz", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/srczip", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/srpm", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/targz", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/wix", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xmake.lua", {st_mode=S_IFREG|0444, st_size=1802, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xpack.lua", {st_mode=S_IFREG|0444, st_size=15408, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xpack_component.lua", {st_mode=S_IFREG|0444, st_size=4617, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/zip", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f11710 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin/main.lua", {st_mode=S_IFREG|0444, st_size=5076, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin/xmake.lua", {st_mode=S_IFREG|0444, st_size=1481, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project", {st_mode=S_IFDIR|0555, st_size=120, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=120, ...}) = 0
getdents64(8, 0x25f11710 /* 12 entries */, 32768) = 360
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/clang", {st_mode=S_IFDIR|0555, st_size=74, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/cmake", {st_mode=S_IFDIR|0555, st_size=28, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/main.lua", {st_mode=S_IFREG|0444, st_size=3096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/make", {st_mode=S_IFDIR|0555, st_size=50, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/ninja", {st_mode=S_IFDIR|0555, st_size=30, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/utils", {st_mode=S_IFDIR|0555, st_size=30, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/vstudio", {st_mode=S_IFDIR|0555, st_size=20, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/vsxmake", {st_mode=S_IFDIR|0555, st_size=64, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/xcode", {st_mode=S_IFDIR|0555, st_size=26, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=3844, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f11710 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo/main.lua", {st_mode=S_IFREG|0444, st_size=6932, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo/xmake.lua", {st_mode=S_IFREG|0444, st_size=2286, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show", {st_mode=S_IFDIR|0555, st_size=92, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=92, ...}) = 0
getdents64(8, 0x25f11710 /* 8 entries */, 32768) = 232
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/info", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/list.lua", {st_mode=S_IFREG|0444, st_size=990, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/lists", {st_mode=S_IFDIR|0555, st_size=256, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/main.lua", {st_mode=S_IFREG|0444, st_size=1643, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/showlist.lua", {st_mode=S_IFREG|0444, st_size=1559, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/xmake.lua", {st_mode=S_IFREG|0444, st_size=1477, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25f11710 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch/main.lua", {st_mode=S_IFREG|0444, st_size=4673, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch/xmake.lua", {st_mode=S_IFREG|0444, st_size=3363, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25f11710 /* 0 entries */, 32768) = 0
close(8)                                = 0
getdents64(7, 0x25f01490 /* 0 entries */, 32768) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1989, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1989
fstat(7, {st_mode=S_IFREG|0444, st_size=1989, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check/xmake.lua", {st_mode=S_IFREG|0444, st_size=1989, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/check/xmake.lua", {st_mode=S_IFREG|0444, st_size=1989, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/*.lua", 0x7ffedd0a3ab0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/*.lua", 0x7ffedd0a3ab0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
fstat(7, {st_mode=S_IFDIR|0555, st_size=1120, ...}) = 0
getdents64(7, 0x25f11710 /* 56 entries */, 32768) = 1848
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/assert.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/catch.lua", {st_mode=S_IFREG|0444, st_size=867, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/coroutine.lua", {st_mode=S_IFREG|0444, st_size=1821, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/debug.lua", {st_mode=S_IFREG|0444, st_size=1232, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/finally.lua", {st_mode=S_IFREG|0444, st_size=879, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_package.lua", {st_mode=S_IFREG|0444, st_size=943, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_packages.lua", {st_mode=S_IFREG|0444, st_size=1365, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/format.lua", {st_mode=S_IFREG|0444, st_size=786, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/get_config.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_config.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_package.lua", {st_mode=S_IFREG|0444, st_size=1121, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/hash.lua", {st_mode=S_IFREG|0444, st_size=2598, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import", {st_mode=S_IFDIR|0555, st_size=28, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import.lua", {st_mode=S_IFREG|0444, st_size=803, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/inherit.lua", {st_mode=S_IFREG|0444, st_size=806, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/interpreter", {st_mode=S_IFDIR|0555, st_size=408, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/io.lua", {st_mode=S_IFREG|0444, st_size=9108, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/ipairs.lua", {st_mode=S_IFREG|0444, st_size=1279, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/irpairs.lua", {st_mode=S_IFREG|0444, st_size=1800, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_arch.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_config.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_host.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_mode.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_plat.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_subhost.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/linuxos.lua", {st_mode=S_IFREG|0444, st_size=1601, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/macos.lua", {st_mode=S_IFREG|0444, st_size=1123, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/math.lua", {st_mode=S_IFREG|0444, st_size=761, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/os.lua", {st_mode=S_IFREG|0444, st_size=13650, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/pairs.lua", {st_mode=S_IFREG|0444, st_size=1195, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/path.lua", {st_mode=S_IFREG|0444, st_size=761, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/print.lua", {st_mode=S_IFREG|0444, st_size=780, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/printf.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/raise.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/string.lua", {st_mode=S_IFREG|0444, st_size=1911, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/table.lua", {st_mode=S_IFREG|0444, st_size=763, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/todisplay.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tonumber.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tostring.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/try.lua", {st_mode=S_IFREG|0444, st_size=3612, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/type.lua", {st_mode=S_IFREG|0444, st_size=745, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/unpack.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/utils.lua", {st_mode=S_IFREG|0444, st_size=4484, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/val.lua", {st_mode=S_IFREG|0444, st_size=1386, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vformat.lua", {st_mode=S_IFREG|0444, st_size=788, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/winos.lua", {st_mode=S_IFREG|0444, st_size=2438, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/wprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/xmake.lua", {st_mode=S_IFREG|0444, st_size=1200, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(7, 0x25f11710 /* 0 entries */, 32768) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/assert.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/assert.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/utils.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4484, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4484
fstat(7, {st_mode=S_IFREG|0444, st_size=4484, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/catch.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=867, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 867
fstat(7, {st_mode=S_IFREG|0444, st_size=867, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/catch.lua", {st_mode=S_IFREG|0444, st_size=867, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/coroutine.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1821, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1821
fstat(7, {st_mode=S_IFREG|0444, st_size=1821, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/coroutine.lua", {st_mode=S_IFREG|0444, st_size=1821, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprint.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprintf.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 784
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/cprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/debug.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1232, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1232
fstat(7, {st_mode=S_IFREG|0444, st_size=1232, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/debug.lua", {st_mode=S_IFREG|0444, st_size=1232, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprint.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprintf.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 784
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/dprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/finally.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=879, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 879
fstat(7, {st_mode=S_IFREG|0444, st_size=879, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/finally.lua", {st_mode=S_IFREG|0444, st_size=879, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_package.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=943, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 943
fstat(7, {st_mode=S_IFREG|0444, st_size=943, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_package.lua", {st_mode=S_IFREG|0444, st_size=943, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_packages.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1365, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1365
fstat(7, {st_mode=S_IFREG|0444, st_size=1365, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/find_packages.lua", {st_mode=S_IFREG|0444, st_size=1365, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/format.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=786, ...}) = 0
brk(0x25f44000)                         = 0x25f44000
read(7, "--!A cross-platform build utilit"..., 16384) = 786
fstat(7, {st_mode=S_IFREG|0444, st_size=786, ...}) = 0
close(7)                                = 0
brk(0x25f40000)                         = 0x25f40000
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/format.lua", {st_mode=S_IFREG|0444, st_size=786, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/get_config.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 778
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/get_config.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_config.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 778
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_config.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_package.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1121, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1121
fstat(7, {st_mode=S_IFREG|0444, st_size=1121, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/has_package.lua", {st_mode=S_IFREG|0444, st_size=1121, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/hash.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2598, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2598
fstat(7, {st_mode=S_IFREG|0444, st_size=2598, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/hash.lua", {st_mode=S_IFREG|0444, st_size=2598, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=803, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 803
fstat(7, {st_mode=S_IFREG|0444, st_size=803, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import.lua", {st_mode=S_IFREG|0444, st_size=803, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/inherit.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=806, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 806
fstat(7, {st_mode=S_IFREG|0444, st_size=806, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/inherit.lua", {st_mode=S_IFREG|0444, st_size=806, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/io.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=9108, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 9108
fstat(7, {st_mode=S_IFREG|0444, st_size=9108, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=9108, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/io.lua", {st_mode=S_IFREG|0444, st_size=9108, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/ipairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1279, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1279
fstat(7, {st_mode=S_IFREG|0444, st_size=1279, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/ipairs.lua", {st_mode=S_IFREG|0444, st_size=1279, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/irpairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1800, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1800
fstat(7, {st_mode=S_IFREG|0444, st_size=1800, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/irpairs.lua", {st_mode=S_IFREG|0444, st_size=1800, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_arch.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 779
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_arch.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_config.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_config.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_host.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 772
fstat(7, {st_mode=S_IFREG|0444, st_size=772, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_host.lua", {st_mode=S_IFREG|0444, st_size=772, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_mode.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 779
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_mode.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_plat.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 779
fstat(7, {st_mode=S_IFREG|0444, st_size=779, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_plat.lua", {st_mode=S_IFREG|0444, st_size=779, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_subhost.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 778
fstat(7, {st_mode=S_IFREG|0444, st_size=778, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/is_subhost.lua", {st_mode=S_IFREG|0444, st_size=778, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/linuxos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1601, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1601
fstat(7, {st_mode=S_IFREG|0444, st_size=1601, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/linuxos.lua", {st_mode=S_IFREG|0444, st_size=1601, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/macos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1123, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1123
fstat(7, {st_mode=S_IFREG|0444, st_size=1123, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/macos.lua", {st_mode=S_IFREG|0444, st_size=1123, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/math.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 761
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/math.lua", {st_mode=S_IFREG|0444, st_size=761, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/os.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 13650
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
brk(0x25f62000)                         = 0x25f62000
fstat(7, {st_mode=S_IFREG|0444, st_size=13650, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/os.lua", {st_mode=S_IFREG|0444, st_size=13650, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/pairs.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1195, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1195
fstat(7, {st_mode=S_IFREG|0444, st_size=1195, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/pairs.lua", {st_mode=S_IFREG|0444, st_size=1195, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/path.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 761
fstat(7, {st_mode=S_IFREG|0444, st_size=761, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/path.lua", {st_mode=S_IFREG|0444, st_size=761, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/print.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=780, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 780
fstat(7, {st_mode=S_IFREG|0444, st_size=780, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/print.lua", {st_mode=S_IFREG|0444, st_size=780, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/printf.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/printf.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/raise.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/raise.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/string.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1911, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1911
fstat(7, {st_mode=S_IFREG|0444, st_size=1911, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/string.lua", {st_mode=S_IFREG|0444, st_size=1911, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/table.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=763, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 763
fstat(7, {st_mode=S_IFREG|0444, st_size=763, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/table.lua", {st_mode=S_IFREG|0444, st_size=763, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/todisplay.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/todisplay.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tonumber.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 753
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tonumber.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tostring.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 753
fstat(7, {st_mode=S_IFREG|0444, st_size=753, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/tostring.lua", {st_mode=S_IFREG|0444, st_size=753, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/try.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3612, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3612
fstat(7, {st_mode=S_IFREG|0444, st_size=3612, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/try.lua", {st_mode=S_IFREG|0444, st_size=3612, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/type.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=745, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 745
fstat(7, {st_mode=S_IFREG|0444, st_size=745, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/type.lua", {st_mode=S_IFREG|0444, st_size=745, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/unpack.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 777
fstat(7, {st_mode=S_IFREG|0444, st_size=777, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/unpack.lua", {st_mode=S_IFREG|0444, st_size=777, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/utils.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4484, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4484
fstat(7, {st_mode=S_IFREG|0444, st_size=4484, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/utils.lua", {st_mode=S_IFREG|0444, st_size=4484, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/val.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1386, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1386
fstat(7, {st_mode=S_IFREG|0444, st_size=1386, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/val.lua", {st_mode=S_IFREG|0444, st_size=1386, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vformat.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 788
fstat(7, {st_mode=S_IFREG|0444, st_size=788, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vformat.lua", {st_mode=S_IFREG|0444, st_size=788, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprint.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprintf.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 784
fstat(7, {st_mode=S_IFREG|0444, st_size=784, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/vprintf.lua", {st_mode=S_IFREG|0444, st_size=784, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/winos.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2438, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2438
fstat(7, {st_mode=S_IFREG|0444, st_size=2438, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/winos.lua", {st_mode=S_IFREG|0444, st_size=2438, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/wprint.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 782
fstat(7, {st_mode=S_IFREG|0444, st_size=782, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/wprint.lua", {st_mode=S_IFREG|0444, st_size=782, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1200, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1200
fstat(7, {st_mode=S_IFREG|0444, st_size=1200, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/xmake.lua", {st_mode=S_IFREG|0444, st_size=1200, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1365, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1365
fstat(7, {st_mode=S_IFREG|0444, st_size=1365, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen/xmake.lua", {st_mode=S_IFREG|0444, st_size=1365, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/doxygen/xmake.lua", {st_mode=S_IFREG|0444, st_size=1365, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2697, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2697
fstat(7, {st_mode=S_IFREG|0444, st_size=2697, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format/xmake.lua", {st_mode=S_IFREG|0444, st_size=2697, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/format/xmake.lua", {st_mode=S_IFREG|0444, st_size=2697, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4410, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4410
fstat(7, {st_mode=S_IFREG|0444, st_size=4410, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/xmake.lua", {st_mode=S_IFREG|0444, st_size=4410, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/lua/xmake.lua", {st_mode=S_IFREG|0444, st_size=4410, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=4535, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 4535
fstat(7, {st_mode=S_IFREG|0444, st_size=4535, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/xmake.lua", {st_mode=S_IFREG|0444, st_size=4535, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/macro/xmake.lua", {st_mode=S_IFREG|0444, st_size=4535, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1802, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1802
fstat(7, {st_mode=S_IFREG|0444, st_size=1802, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xmake.lua", {st_mode=S_IFREG|0444, st_size=1802, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/pack/xmake.lua", {st_mode=S_IFREG|0444, st_size=1802, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/base/cpu.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=13006, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 13006
fstat(7, {st_mode=S_IFREG|0444, st_size=13006, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=13006, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/dev/urandom", O_RDONLY|O_NONBLOCK) = 7
read(7, "r\257\372]\237\231s\244", 8)   = 8
close(7)                                = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/dev/urandom", O_RDONLY|O_NONBLOCK) = 7
read(7, "\324\341\266\271X\305\275\330", 8) = 8
close(7)                                = 0
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm/cat", 0x7ffedd0a3ab0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
mmap(NULL, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f79a94ba000
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone3({flags=CLONE_VM|CLONE_VFORK|CLONE_CLEAR_SIGHAND, exit_signal=SIGCHLD, stack=0x7f79a94ba000, stack_size=0x9000}, 88) = 887347
munmap(0x7f79a94ba000, 36864)           = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
wait4(887347, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 887347
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=887347, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
openat(AT_FDCWD, "/tmp/.xmake1000/240904/_CE642C29498A4D00859D1FE79038C640", O_RDONLY|O_NONBLOCK) = 7
read(7, "processor\t: 0\nvendor_id\t: Genuin"..., 16384) = 14568
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=14568, ...}) = 0
close(7)                                = 0
openat(AT_FDCWD, "/tmp/.xmake1000/240904/_FFA8149F842242308692BA71CA155740", O_RDONLY|O_NONBLOCK) = 7
read(7, "", 16384)                      = 0
fstat(7, {st_mode=S_IFREG|0755, st_size=0, ...}) = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904/_FFA8149F842242308692BA71CA155740", {st_mode=S_IFREG|0755, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904/_CE642C29498A4D00859D1FE79038C640", {st_mode=S_IFREG|0755, st_size=14568, ...}, AT_SYMLINK_NOFOLLOW) = 0
unlink("/tmp/.xmake1000/240904/_CE642C29498A4D00859D1FE79038C640") = 0
newfstatat(AT_FDCWD, "/tmp/.xmake1000/240904/_FFA8149F842242308692BA71CA155740", {st_mode=S_IFREG|0755, st_size=0, ...}, AT_SYMLINK_NOFOLLOW) = 0
unlink("/tmp/.xmake1000/240904/_FFA8149F842242308692BA71CA155740") = 0
access("/proc/stat", F_OK)              = 0
openat(AT_FDCWD, "/proc/stat", O_RDONLY) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
read(7, "cpu  7714986 2045 1504868 874903"..., 1024) = 1024
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1481, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1481
fstat(7, {st_mode=S_IFREG|0444, st_size=1481, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin/xmake.lua", {st_mode=S_IFREG|0444, st_size=1481, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/plugin/xmake.lua", {st_mode=S_IFREG|0444, st_size=1481, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3844, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3844
fstat(7, {st_mode=S_IFREG|0444, st_size=3844, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=3844, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=3844, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2286, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2286
fstat(7, {st_mode=S_IFREG|0444, st_size=2286, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo/xmake.lua", {st_mode=S_IFREG|0444, st_size=2286, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/repo/xmake.lua", {st_mode=S_IFREG|0444, st_size=2286, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1477, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1477
fstat(7, {st_mode=S_IFREG|0444, st_size=1477, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/xmake.lua", {st_mode=S_IFREG|0444, st_size=1477, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/show/xmake.lua", {st_mode=S_IFREG|0444, st_size=1477, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3363, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3363
fstat(7, {st_mode=S_IFREG|0444, st_size=3363, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch/xmake.lua", {st_mode=S_IFREG|0444, st_size=3363, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/plugins/watch/xmake.lua", {st_mode=S_IFREG|0444, st_size=3363, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/*/xmake.lua", 0x7ffedd0a3dd0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
fstat(7, {st_mode=S_IFDIR|0555, st_size=156, ...}) = 0
getdents64(7, 0x25e88fb0 /* 15 entries */, 32768) = 448
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build", {st_mode=S_IFDIR|0555, st_size=132, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=132, ...}) = 0
getdents64(8, 0x25e90ff0 /* 9 entries */, 32768) = 280
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/build.lua", {st_mode=S_IFREG|0444, st_size=12419, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/build_files.lua", {st_mode=S_IFREG|0444, st_size=7391, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/check.lua", {st_mode=S_IFREG|0444, st_size=2631, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/cleaner.lua", {st_mode=S_IFREG|0444, st_size=3112, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/kinds", {st_mode=S_IFDIR|0555, st_size=140, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/main.lua", {st_mode=S_IFREG|0444, st_size=6462, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/xmake.lua", {st_mode=S_IFREG|0444, st_size=3561, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean/main.lua", {st_mode=S_IFREG|0444, st_size=4666, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean/xmake.lua", {st_mode=S_IFREG|0444, st_size=1487, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config", {st_mode=S_IFDIR|0555, st_size=110, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=110, ...}) = 0
getdents64(8, 0x25e90ff0 /* 7 entries */, 32768) = 216
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/configfiles.lua", {st_mode=S_IFREG|0444, st_size=12370, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/main.lua", {st_mode=S_IFREG|0444, st_size=14624, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/menuconf.lua", {st_mode=S_IFREG|0444, st_size=12702, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/scangen.lua", {st_mode=S_IFREG|0444, st_size=4510, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/xmake.lua", {st_mode=S_IFREG|0444, st_size=11736, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/main.lua", {st_mode=S_IFREG|0444, st_size=5466, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/xmake.lua", {st_mode=S_IFREG|0444, st_size=7041, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global", {st_mode=S_IFDIR|0555, st_size=58, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=58, ...}) = 0
getdents64(8, 0x25e90ff0 /* 5 entries */, 32768) = 144
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/main.lua", {st_mode=S_IFREG|0444, st_size=2157, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/menuconf.lua", {st_mode=S_IFREG|0444, st_size=9453, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/xmake.lua", {st_mode=S_IFREG|0444, st_size=6578, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install", {st_mode=S_IFDIR|0555, st_size=90, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=90, ...}) = 0
getdents64(8, 0x25e90ff0 /* 6 entries */, 32768) = 184
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/install.lua", {st_mode=S_IFREG|0444, st_size=3502, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/install_admin.lua", {st_mode=S_IFREG|0444, st_size=1568, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/main.lua", {st_mode=S_IFREG|0444, st_size=4662, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/xmake.lua", {st_mode=S_IFREG|0444, st_size=2491, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package", {st_mode=S_IFDIR|0555, st_size=68, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=68, ...}) = 0
getdents64(8, 0x25e90ff0 /* 7 entries */, 32768) = 208
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/local", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/main.lua", {st_mode=S_IFREG|0444, st_size=836, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/oldpkg", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/remote", {st_mode=S_IFDIR|0555, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/xmake.lua", {st_mode=S_IFREG|0444, st_size=2143, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require/main.lua", {st_mode=S_IFREG|0444, st_size=3936, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require/xmake.lua", {st_mode=S_IFREG|0444, st_size=7996, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run/main.lua", {st_mode=S_IFREG|0444, st_size=7815, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run/xmake.lua", {st_mode=S_IFREG|0444, st_size=3147, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service/main.lua", {st_mode=S_IFREG|0444, st_size=2595, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service/xmake.lua", {st_mode=S_IFREG|0444, st_size=5254, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test/main.lua", {st_mode=S_IFREG|0444, st_size=17136, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test/xmake.lua", {st_mode=S_IFREG|0444, st_size=2392, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall", {st_mode=S_IFDIR|0555, st_size=98, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=98, ...}) = 0
getdents64(8, 0x25e90ff0 /* 6 entries */, 32768) = 192
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/main.lua", {st_mode=S_IFREG|0444, st_size=2990, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/uninstall.lua", {st_mode=S_IFREG|0444, st_size=3543, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/uninstall_admin.lua", {st_mode=S_IFREG|0444, st_size=1493, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/xmake.lua", {st_mode=S_IFREG|0444, st_size=2705, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update", {st_mode=S_IFDIR|0555, st_size=34, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
fstat(8, {st_mode=S_IFDIR|0555, st_size=34, ...}) = 0
getdents64(8, 0x25e90ff0 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update/main.lua", {st_mode=S_IFREG|0444, st_size=19200, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update/xmake.lua", {st_mode=S_IFREG|0444, st_size=5297, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(8, 0x25e90ff0 /* 0 entries */, 32768) = 0
close(8)                                = 0
getdents64(7, 0x25e88fb0 /* 0 entries */, 32768) = 0
close(7)                                = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3561, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3561
fstat(7, {st_mode=S_IFREG|0444, st_size=3561, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/xmake.lua", {st_mode=S_IFREG|0444, st_size=3561, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/build/xmake.lua", {st_mode=S_IFREG|0444, st_size=3561, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=1487, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 1487
fstat(7, {st_mode=S_IFREG|0444, st_size=1487, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean/xmake.lua", {st_mode=S_IFREG|0444, st_size=1487, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/clean/xmake.lua", {st_mode=S_IFREG|0444, st_size=1487, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=11736, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 11736
fstat(7, {st_mode=S_IFREG|0444, st_size=11736, ...}) = 0
fstat(7, {st_mode=S_IFREG|0444, st_size=11736, ...}) = 0
close(7)                                = 0
mmap(NULL, 135168, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79a94a2000
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/xmake.lua", {st_mode=S_IFREG|0444, st_size=11736, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/config/xmake.lua", {st_mode=S_IFREG|0444, st_size=11736, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=7041, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 7041
fstat(7, {st_mode=S_IFREG|0444, st_size=7041, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/xmake.lua", {st_mode=S_IFREG|0444, st_size=7041, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/xmake.lua", {st_mode=S_IFREG|0444, st_size=7041, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=6578, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 6578
fstat(7, {st_mode=S_IFREG|0444, st_size=6578, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/xmake.lua", {st_mode=S_IFREG|0444, st_size=6578, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/global/xmake.lua", {st_mode=S_IFREG|0444, st_size=6578, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2491, ...}) = 0
brk(0x25f84000)                         = 0x25f84000
read(7, "--!A cross-platform build utilit"..., 16384) = 2491
fstat(7, {st_mode=S_IFREG|0444, st_size=2491, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/xmake.lua", {st_mode=S_IFREG|0444, st_size=2491, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/install/xmake.lua", {st_mode=S_IFREG|0444, st_size=2491, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2143, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2143
fstat(7, {st_mode=S_IFREG|0444, st_size=2143, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/xmake.lua", {st_mode=S_IFREG|0444, st_size=2143, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/package/xmake.lua", {st_mode=S_IFREG|0444, st_size=2143, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=7996, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 7996
fstat(7, {st_mode=S_IFREG|0444, st_size=7996, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require/xmake.lua", {st_mode=S_IFREG|0444, st_size=7996, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/require/xmake.lua", {st_mode=S_IFREG|0444, st_size=7996, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=3147, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 3147
fstat(7, {st_mode=S_IFREG|0444, st_size=3147, ...}) = 0
brk(0x25fa5000)                         = 0x25fa5000
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run/xmake.lua", {st_mode=S_IFREG|0444, st_size=3147, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/run/xmake.lua", {st_mode=S_IFREG|0444, st_size=3147, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=5254, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 5254
fstat(7, {st_mode=S_IFREG|0444, st_size=5254, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service/xmake.lua", {st_mode=S_IFREG|0444, st_size=5254, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/service/xmake.lua", {st_mode=S_IFREG|0444, st_size=5254, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2392, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2392
fstat(7, {st_mode=S_IFREG|0444, st_size=2392, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test/xmake.lua", {st_mode=S_IFREG|0444, st_size=2392, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/test/xmake.lua", {st_mode=S_IFREG|0444, st_size=2392, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=2705, ...}) = 0
read(7, "--!A cross-platform build utilit"..., 16384) = 2705
fstat(7, {st_mode=S_IFREG|0444, st_size=2705, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/xmake.lua", {st_mode=S_IFREG|0444, st_size=2705, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/uninstall/xmake.lua", {st_mode=S_IFREG|0444, st_size=2705, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update/xmake.lua", O_RDONLY|O_NONBLOCK) = 7
fstat(7, {st_mode=S_IFREG|0444, st_size=5297, ...}) = 0
brk(0x25fc9000)                         = 0x25fc9000
read(7, "--!A cross-platform build utilit"..., 16384) = 5297
fstat(7, {st_mode=S_IFREG|0444, st_size=5297, ...}) = 0
close(7)                                = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update/xmake.lua", {st_mode=S_IFREG|0444, st_size=5297, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/update/xmake.lua", {st_mode=S_IFREG|0444, st_size=5297, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev/shm/xmake.lua", 0x7ffedd0a3ac0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
getuid()                                = 1000
geteuid()                               = 1000
newfstatat(AT_FDCWD, "/dev/shm/xmake.lua", 0x7ffedd0a40e0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=512*1024}) = 0
epoll_create(1024)                      = 7
socketpair(AF_UNIX, SOCK_STREAM, 0, [8, 9]) = 0
fcntl(8, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(8, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
fcntl(9, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(9, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
epoll_ctl(7, EPOLL_CTL_ADD, 9, {events=EPOLLIN, data={u32=9, u64=9}}) = 0
getcwd("/dev/shm", 4095)                = 9
brk(0x25fea000)                         = 0x25fea000
brk(0x2600b000)                         = 0x2600b000
brk(0x2602c000)                         = 0x2602c000
brk(0x26051000)                         = 0x26051000
brk(0x26075000)                         = 0x26075000
brk(0x26099000)                         = 0x26099000
brk(0x260be000)                         = 0x260be000
brk(0x260df000)                         = 0x260df000
brk(0x26100000)                         = 0x26100000
brk(0x26121000)                         = 0x26121000
brk(0x26144000)                         = 0x26144000
brk(0x26168000)                         = 0x26168000
brk(0x2618d000)                         = 0x2618d000
brk(0x261b2000)                         = 0x261b2000
brk(0x261d7000)                         = 0x261d7000
brk(0x261fd000)                         = 0x261fd000
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/main.lua", {st_mode=S_IFREG|0444, st_size=5466, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/main.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=5466, ...}) = 0
read(10, "--!A cross-platform build utilit"..., 16384) = 5466
fstat(10, {st_mode=S_IFREG|0444, st_size=5466, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/main.lua", {st_mode=S_IFREG|0444, st_size=5466, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/base/option.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/base/option", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/base/option.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/base/option", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/base/option.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/base/option", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/base/option.lua", {st_mode=S_IFREG|0444, st_size=3347, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/base/option.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=3347, ...}) = 0
read(10, "--!A cross-platform build utilit"..., 16384) = 3347
fstat(10, {st_mode=S_IFREG|0444, st_size=3347, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/base/option.lua", {st_mode=S_IFREG|0444, st_size=3347, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/project/project.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/project/project", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/project/project.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/project/project", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/project/project.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/project/project", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/project.lua", {st_mode=S_IFREG|0444, st_size=9465, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/project.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=9465, ...}) = 0
read(10, "--!A cross-platform build utilit"..., 16384) = 9465
fstat(10, {st_mode=S_IFREG|0444, st_size=9465, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=9465, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/project.lua", {st_mode=S_IFREG|0444, st_size=9465, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/project/template.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/actions/create/core/project/template", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/project/template.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/wzy/.xmake/modules/core/project/template", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/project/template.lua", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/modules/core/project/template", 0x7ffedd0a3b10, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/template.lua", {st_mode=S_IFREG|0444, st_size=1256, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=1256, ...}) = 0
read(10, "--!A cross-platform build utilit"..., 16384) = 1256
fstat(10, {st_mode=S_IFREG|0444, st_size=1256, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/sandbox/modules/import/core/project/template.lua", {st_mode=S_IFREG|0444, st_size=1256, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/core/project/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=4269, ...}) = 0
read(10, "--!A cross-platform build utilit"..., 16384) = 4269
fstat(10, {st_mode=S_IFREG|0444, st_size=4269, ...}) = 0
close(10)                               = 0
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=140, ...}, AT_SYMLINK_NOFOLLOW) = 0
chdir("/dev/shm")                       = 0
getcwd("/dev/shm", 4095)                = 9
ioctl(1, TCGETS, 0x7ffedd0a4b40)        = -1 ENOTTY (Inappropriate ioctl for device)
fstat(1, {st_mode=S_IFIFO|0600, st_size=0, ...}) = 0
fstat(1, {st_mode=S_IFIFO|0600, st_size=0, ...}) = 0
write(1, "\33[0m\33[1mcreate shm ...\33[0m\n", 27[0m[1mcreate shm ...[0m
) = 27
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/*/template.lua", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/*/template.lua", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 10
fstat(10, {st_mode=S_IFDIR|0555, st_size=176, ...}) = 0
getdents64(10, 0x260aedf0 /* 11 entries */, 32768) = 352
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/template.lua", {st_mode=S_IFREG|0444, st_size=53, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary", {st_mode=S_IFDIR|0555, st_size=58, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=58, ...}) = 0
getdents64(11, 0x260b6e30 /* 5 entries */, 32768) = 144
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/.gitignore", {st_mode=S_IFREG|0444, st_size=56, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/project", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared", {st_mode=S_IFDIR|0555, st_size=58, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=58, ...}) = 0
getdents64(11, 0x260b6e30 /* 5 entries */, 32768) = 144
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/.gitignore", {st_mode=S_IFREG|0444, st_size=56, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/project", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console/template.lua", {st_mode=S_IFREG|0444, st_size=96, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli", {st_mode=S_IFDIR|0555, st_size=38, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
fstat(11, {st_mode=S_IFDIR|0555, st_size=38, ...}) = 0
getdents64(11, 0x260b6e30 /* 4 entries */, 32768) = 112
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli/template.lua", {st_mode=S_IFREG|0444, st_size=93, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(11, 0x260b6e30 /* 0 entries */, 32768) = 0
close(11)                               = 0
getdents64(10, 0x260aedf0 /* 0 entries */, 32768) = 0
close(10)                               = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=53, ...}) = 0
read(10, "template(\"console\")\n    add_conf"..., 16384) = 53
fstat(10, {st_mode=S_IFREG|0444, st_size=53, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/template.lua", {st_mode=S_IFREG|0444, st_size=53, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/template.lua", {st_mode=S_IFREG|0444, st_size=53, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=59, ...}) = 0
read(10, "template(\"module.binary\")\n    ad"..., 16384) = 59
fstat(10, {st_mode=S_IFREG|0444, st_size=59, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.binary/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=59, ...}) = 0
read(10, "template(\"module.shared\")\n    ad"..., 16384) = 59
fstat(10, {st_mode=S_IFREG|0444, st_size=59, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/module.shared/template.lua", {st_mode=S_IFREG|0444, st_size=59, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=52, ...}) = 0
read(10, "template(\"shared\")\n    add_confi"..., 16384) = 52
fstat(10, {st_mode=S_IFREG|0444, st_size=52, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/shared/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=52, ...}) = 0
read(10, "template(\"static\")\n    add_confi"..., 16384) = 52
fstat(10, {st_mode=S_IFREG|0444, st_size=52, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/static/template.lua", {st_mode=S_IFREG|0444, st_size=52, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=96, ...}) = 0
read(10, "template(\"tbox.console\")\n    add"..., 16384) = 96
fstat(10, {st_mode=S_IFREG|0444, st_size=96, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console/template.lua", {st_mode=S_IFREG|0444, st_size=96, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.console/template.lua", {st_mode=S_IFREG|0444, st_size=96, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=373, ...}) = 0
read(10, "template(\"tbox.shared\")\n    add_"..., 16384) = 373
fstat(10, {st_mode=S_IFREG|0444, st_size=373, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.shared/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=373, ...}) = 0
read(10, "template(\"tbox.static\")\n    add_"..., 16384) = 373
fstat(10, {st_mode=S_IFREG|0444, st_size=373, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/tbox.static/template.lua", {st_mode=S_IFREG|0444, st_size=373, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli/template.lua", O_RDONLY|O_NONBLOCK) = 10
fstat(10, {st_mode=S_IFREG|0444, st_size=93, ...}) = 0
read(10, "template(\"xmake.cli\")\n    add_co"..., 16384) = 93
fstat(10, {st_mode=S_IFREG|0444, st_size=93, ...}) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli/template.lua", {st_mode=S_IFREG|0444, st_size=93, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/xmake.cli/template.lua", {st_mode=S_IFREG|0444, st_size=93, ...}, AT_SYMLINK_NOFOLLOW) = 0
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm/shm", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/shm", 0x7ffedd0a3ca0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
mkdir("/dev/shm/shm", 0777)             = 0
newfstatat(AT_FDCWD, "/dev/shm/shm/xmake.lua", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/shm/.xmake", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/shm/.xmake", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/dev/shm/shm/.xmake", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/dev/shm/shm", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 10
fstat(10, {st_mode=S_IFDIR|0755, st_size=40, ...}) = 0
getdents64(10, 0x260aedf0 /* 2 entries */, 32768) = 48
getdents64(10, 0x260aedf0 /* 0 entries */, 32768) = 0
close(10)                               = 0
getcwd("/dev/shm", 4095)                = 9
newfstatat(AT_FDCWD, "/dev/shm/shm", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
chdir("/dev/shm/shm")                   = 0
getcwd("/dev/shm/shm", 4095)            = 13
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project", {st_mode=S_IFDIR|0555, st_size=24, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/*", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/*", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 10
fstat(10, {st_mode=S_IFDIR|0555, st_size=24, ...}) = 0
getdents64(10, 0x260aedf0 /* 4 entries */, 32768) = 104
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src", {st_mode=S_IFDIR|0555, st_size=12, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=121, ...}, AT_SYMLINK_NOFOLLOW) = 0
getdents64(10, 0x260aedf0 /* 0 entries */, 32768) = 0
close(10)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src", {st_mode=S_IFDIR|0555, st_size=12, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src", {st_mode=S_IFDIR|0555, st_size=12, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev/shm/shm", {st_mode=S_IFDIR|0755, st_size=40, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 10
fstat(10, {st_mode=S_IFDIR|0555, st_size=12, ...}) = 0
getdents64(10, 0x260aedf0 /* 3 entries */, 32768) = 80
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src/main.c", {st_mode=S_IFREG|0444, st_size=100, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev/shm/shm/src/main.c", 0x7ffedd09e7c0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src/main.c", {st_mode=S_IFREG|0444, st_size=100, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/src/main.c", O_RDONLY) = 11
openat(AT_FDCWD, "/dev/shm/shm/src/main.c", O_RDWR|O_CREAT|O_TRUNC, 0444) = -1 ENOENT (No such file or directory)
mkdir("/dev/shm/shm/src", 0777)         = 0
openat(AT_FDCWD, "/dev/shm/shm/src/main.c", O_RDWR|O_CREAT|O_TRUNC, 0444) = 12
fstat(11, {st_mode=S_IFREG|0444, st_size=100, ...}) = 0
sendfile(12, 11, [0] => [100], 100)     = 100
close(11)                               = 0
close(12)                               = 0
getdents64(10, 0x260aedf0 /* 0 entries */, 32768) = 0
close(10)                               = 0
access("/dev/shm/shm/src", F_OK)        = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=121, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev/shm/shm", {st_mode=S_IFDIR|0755, st_size=60, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/xmake.lua", {st_mode=S_IFREG|0444, st_size=121, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/templates/c/console/project/xmake.lua", O_RDONLY) = 10
openat(AT_FDCWD, "/dev/shm/shm/xmake.lua", O_RDWR|O_CREAT|O_TRUNC, 0444) = 11
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
sendfile(11, 10, [0] => [121], 121)     = 121
close(10)                               = 0
close(11)                               = 0
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/scripts/gitignore", {st_mode=S_IFREG|0444, st_size=56, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/dev/shm/shm/.gitignore", 0x7ffedd0a3cb0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/scripts/gitignore", {st_mode=S_IFREG|0444, st_size=56, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/scripts/gitignore", O_RDONLY) = 10
openat(AT_FDCWD, "/dev/shm/shm/.gitignore", O_RDWR|O_CREAT|O_TRUNC, 0444) = 11
fstat(10, {st_mode=S_IFREG|0444, st_size=56, ...}) = 0
sendfile(11, 10, [0] => [56], 56)       = 56
close(10)                               = 0
close(11)                               = 0
getcwd("/dev/shm/shm", 4095)            = 13
openat(AT_FDCWD, "/dev/shm/shm/xmake.lua", O_RDONLY|O_NONBLOCK) = 10
read(10, "add_rules(\"mode.debug\", \"mode.re"..., 16384) = 121
getcwd("/dev/shm/shm", 4094)            = 13
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=121, ...}) = 0
close(10)                               = 0
openat(AT_FDCWD, "/nix/store/hhsrvjpljhnnhi2x6pznln6ghyzi2m4j-xmake-2.9.4/share/xmake/scripts/faq.lua", O_RDONLY|O_NONBLOCK) = 10
read(10, "--\n-- If you want to known more "..., 16384) = 1779
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
fstat(10, {st_mode=S_IFREG|0444, st_size=1779, ...}) = 0
close(10)                               = 0
getcwd("/dev/shm/shm", 4095)            = 13
openat(AT_FDCWD, "/dev/shm/shm/xmake.lua", O_RDWR|O_CREAT|O_TRUNC|O_NONBLOCK, 0644) = -1 EACCES (Permission denied)
getcwd("/dev/shm/shm", 4095)            = 13
newfstatat(AT_FDCWD, "/dev/shm", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=160, ...}, AT_SYMLINK_NOFOLLOW) = 0
chdir("/dev/shm")                       = 0
getcwd("/dev/shm", 4095)                = 9
write(1, "\33[0m\33[1;38;2;255;0;0;1merror: \33["..., 97[0m[1;38;2;255;0;0;1merror: [0mcannot open file: xmake.lua, Not access because it is busy[0m
) = 97
brk(0x25ff0000)                         = 0x25ff0000
munmap(0x7f79a94a2000, 135168)          = 0
sendto(8, "k", 1, 0, NULL, 0)           = 1
close(8)                                = 0
close(9)                                = 0
close(7)                                = 0
exit_group(-1)                          = ?
+++ exited with 255 +++
```
