From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjsonrpccpp: jsonrpcstub: cannot open shared object file
Date: Fri, 26 Jul 2024 07:32:27 +0000
Message-ID: <330100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330100
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs\#libjson-rpc-cpp`
2. `./result/bin/jsonrpcstub`
```
./result/bin/jsonrpcstub: error while loading shared libraries: libjsonrpccpp-stub.so.1: cannot open shared object file: No such file or directory
```
```
$ ldd result/bin/jsonrpcstub
	linux-vdso.so.1 (0x00007ffc8993c000)
	libjsonrpccpp-stub.so.1 => not found
	libjsonrpccpp-common.so.1 => not found
	libjsoncpp.so.25 => /nix/store/njx2n15mgj324ka8jpfwqq4yq9d4rbni-jsoncpp-1.9.5/lib/libjsoncpp.so.25 (0x00007f79a0bbc000)
	libargtable3.so.0 => /nix/store/mjqdnimyq0qxw5s0drgnrqv92dasyjn0-argtable-3.2.2/lib/libargtable3.so.0 (0x00007f79a0baa000)
	libstdc++.so.6 => /nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x00007f79a0800000)
	libm.so.6 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libm.so.6 (0x00007f79a0ac5000)
	libgcc_s.so.1 => /nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x00007f79a0aa0000)
	libc.so.6 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libc.so.6 (0x00007f79a0612000)
	/nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/ld-linux-x86-64.so.2 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f79a0c00000)
```
### Notify maintainers

no maintainers :<

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.05"`
 - channels(sigmanificient): `""`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330100
