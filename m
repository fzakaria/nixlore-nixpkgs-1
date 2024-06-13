From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_kvmtool_2023-07-12_=E2=86=92_New_snapshot_versi?= =?utf-8?q?on?=
Date: Thu, 13 Jun 2024 16:50:20 +0000
Message-ID: <319611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319611
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: kvmtool
- Latest released version:
2023-07-12-unstable
- Current version on the unstable channel: kvmtool does not have a release channel. Just follow master

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@astro @mfrw

Kvmtool-2023-07-12 does not run on Linux 6.9.3 #1-NixOS. It complains about some lacked features of KVM.
```
lkvm run -k /boot/EFI/nixos/kernel-6.9.3-43phjnq2svdisbrjsw27ilko7tccnfvo3ll7bfaio4vvguotngja.efi  -i /boot/EFI/nixos/initrd-6.9.3-5gy36mie4gpyzbgis2ljarxswu7lfb3hf6xd5tpxgaxqlsfx343a.efi --loglevel debug
  Info: # lkvm run -k /boot/EFI/nixos/kernel-6.9.3-43phjnq2svdisbrjsw27ilko7tccnfvo3ll7bfaio4vvguotngja.efi -m 1472 -c 20 --name guest-6001
KVM_CREATE_PIT2 ioctl: No such file or directory
```
However the master-branch version built directly from github does.
```
./lkvm run -k /boot/EFI/nixos/kernel-6.9.3-43phjnq2svdisbrjsw27ilko7tccnfvo3ll7bfaio4vvguotngja.efi  -i /boot/EFI/nixos/initrd-6.9.3-5gy36mie4gpyzbgis2ljarxswu7lfb3hf6xd5tpxgaxqlsfx343a.efi                 
  Info: # lkvm run -k /boot/EFI/nixos/kernel-6.9.3-43phjnq2svdisbrjsw27ilko7tccnfvo3ll7bfaio4vvguotngja.efi -m 1472 -c 20 --name guest-6098
PPrroobbiinngg  EEDDDD  ((eedddd==ooffff  ttoo  ddiissaabbllee))......  ookk

No EFI environment detected.
early console in extract_kernel
input_data: 0x0000000003ab12cc
input_len: 0x0000000000a9a8a5
output: 0x0000000001000000
output_len: 0x00000000034f6070
kernel_total_size: 0x0000000002a30000
needed_size: 0x0000000003600000
trampoline_32bit: 0x0000000000000000
Physical KASLR using RDRAND RDTSC...
Virtual KASLR using RDRAND RDTSC...

Decompressing Linux... No EFI environment detected.
Parsing ELF... Performing relocations... done.
Booting the kernel (entry_offset: 0x000000000000007a).
[    0.000000] Linux version 6.9.3 (nixbld@localhost) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.41) #1-NixOS SMP PREEMPT_DYNAMIC Thu May 30 07:45:04 UTC 2024
[    0.000000] Command line: noapic noacpi pci=conf1 reboot=k panic=1 i8042.direct=1 i8042.dumbkbd=1 i8042.nopnp=1 earlyprintk=serial i8042.noaux=1 console=ttyS0 root=/dev/vda rw 
[    0.000000] BIOS-provided physical RAM map:
......
```
-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319611
