From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages.rtl8821ce: fix build on 6.14
Date: Sun, 30 Mar 2025 15:42:37 +0000
Message-ID: <394640.c2764619443@nixpkgs.nixlore.dev>
In-Reply-To: <394640@nixpkgs.nixlore.dev>
References: <394640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394640#issuecomment-2764619443
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394640`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14157330273

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394640-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8adv5l726q14w7nycgnbmqkcjy9992f0-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/m4w1cz03yib62d82gad8hp3hmqkrymfc-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/sryhmdfcrp6s3qmqvg63ps0b0l50k8lv-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/k463ci35nyairjc5hz154sbvik8936zc-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/n5a9hl8qars9z0g38m9221d3wzsqffzp-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/pfs88f7r6q4piblf2zvrrwj7qzbn7b5n-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/y23f483mgz3hk5z6p694shdi96hl20hl-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/m2b0xq6yhqwp1q3wavqscj9ldc18zs4b-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/dynnbqlwan17xb7il1ar085hab8pj986-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/m0x0jc7w3jxzkm5py7mh8cc9c57dgi7z-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/by6mn1wmp2hivqwnnikmg76ibq2g80bf-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/1pd0kz0418lkxpdmkajmmmfwa049jid1-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/nzkv6sf29nfgbm51qlzzqjap7yrky6m4-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/rik377ziaf7wnji5bybadx0mcz875xr6-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/p1r2cy0caayd5mkr2ilcq2gx4dh1s14w-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/1di9n182am7akb1cngirlcj5aiwr91l1-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/8hxbigm9vnf9r5ngh8wgh2zrr4i7cs1s-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/j664hynb9ggddpszd688h2w333ms05q1-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/5h7gi8j84ikdfk7739a40xihl6aw9b0g-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/w2bb9ig3s4krag4vqd2729shijclh0vn-rtl8821ce-0-unstable-2025-03-12
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce

  :white_check_mark: 20 packages built:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxPackages_5_15_hardened.rtl8821ce (linuxKernel.packages.linux_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxKernel.packages.linux_6_12.rtl8821ce
- linuxPackages_6_12_hardened.rtl8821ce (linuxKernel.packages.linux_6_12_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_13.rtl8821ce
- linuxPackages_6_13_hardened.rtl8821ce (linuxKernel.packages.linux_6_13_hardened.rtl8821ce)
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_14.rtl8821ce)
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_6.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_6_6_hardened.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
