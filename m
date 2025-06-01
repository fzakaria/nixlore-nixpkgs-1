From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: 0-unstable-2025-05-02 -> 0-unstable-2025-05-31
Date: Sun, 01 Jun 2025 02:07:52 +0000
Message-ID: <412744.c2926283189@nixpkgs.nixlore.dev>
In-Reply-To: <412744@nixpkgs.nixlore.dev>
References: <412744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412744#issuecomment-2926283189
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412744`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15369610964

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lkwyh917jvaf8alnxhlagf0lxwnrmdb7-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/yc6y0f7y5dw7pn1kc2a95w138dbzch7g-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/s612kllfdzhpnax37nhhcgiqclhg4z3r-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/a0ajni8da5ild1xmwbrjjnw6b8z0igrp-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/xqxylxk9m29s9ffnpp4qzg2f705m8jgm-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/w4c4kbfka51kkcrbx0da5zqxj32bna91-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/b9grpc1ahgr9svynzzhc6rl2wpvhfg7b-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/zp5hgy3z7ikwjbn0szjikna5ndmqqsnr-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/77q72bkdni32wk0skqi5mgkc2fi99dwq-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/g084nakv9fg3js5gcb942qsi3y6lgkfl-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/wyjpp1i7ga6sg8z9nvnhi14hjfwd1rmi-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/gvyx16blcxpf0jmfcxjrzfjhbw2acmw8-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/v62chiayiilc5wsqhlbbsv15g852rxx1-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/aw0h37hldzlccq26g3dkjyxqh4ib46qy-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/w8pf7xw89d1086bykifbfv6z2078rkbh-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/9sh5524s8l5ws1qghfzs1chr2laisl4g-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/lkpnjfd8mqcp451dzfxr956di3g0xp89-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/sffrffmzq2kd9x95g4yqgnpjj9pjnblx-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/zhb39c4hjxkbl12s2k5lkp3mgwwgk5nb-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/2a94x15gjrgpa51falwnwpdj4dkp2ay0-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/k42wvy5zkqwvrql2532z1bq3nbaz9p8r-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/82ipr8hghzbrg47q2civnadxnkh0hyfc-rtl8821ce-0-unstable-2025-05-31 \
  /nix/store/nhqvcwiqsjzw5rr831166396a95wxyfw-rtl8821ce-0-unstable-2025-05-31
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 23 packages built:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxPackages_5_15_hardened.rtl8821ce (linuxKernel.packages.linux_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_12.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_6_12_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_13.rtl8821ce
- linuxPackages_6_13_hardened.rtl8821ce (linuxKernel.packages.linux_6_13_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_14.rtl8821ce
- linuxPackages_6_14_hardened.rtl8821ce (linuxKernel.packages.linux_6_14_hardened.rtl8821ce)
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_15.rtl8821ce)
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxPackages_ham.rtl8821ce (linuxKernel.packages.linux_ham.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
