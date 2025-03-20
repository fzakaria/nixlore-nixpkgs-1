From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: VMware Horizon Client not installing on NixOS 24.11
Date: Thu, 20 Mar 2025 08:54:21 +0000
Message-ID: <391515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391515
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug: VMware Horizon Client not installing on NixOS 24.11 =>

```
curl: (92) HTTP/2 stream 1 was not closed cleanly: INTERNAL_ERROR (err 2)
error: cannot download VMware-Horizon-Client-Linux-2312.1-8.12.1-23543969.tar.gz from any mirror
error: builder for '/nix/store/kk1ipv7yh1b1r7hl30c6pqc6zv149mdi-VMware-Horizon-Client-Linux-2312.1-8.12.1-23543969.tar.gz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/2x9m4nzvja11l3813fnm1b96jwdasslp-vmware-horizon-files-2312.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lhdr6aw7a1ag47cfxgl5j2szwpnj9gg6-vmware-horizon-client-2312.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jhjca3fk5s25iywcb5b5bv7qym2zy22n-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nf8dwypl9xnwzyv7z19cvj936cmlax1c-nixos-system-i5-6500-24.11.715814.da044451c6a7.drv' failed to build
```

![Image](https://github.com/user-attachments/assets/ac7f27d3-789c-4302-8849-5139f2781e28)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391515
