From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: fix build on 6.14
Date: Sun, 30 Mar 2025 13:15:14 +0000
Message-ID: <394419.c2764559206@nixpkgs.nixlore.dev>
In-Reply-To: <394419@nixpkgs.nixlore.dev>
References: <394419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394419#issuecomment-2764559206
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394419`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14156200877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394419-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vwqlcwcivx3gh8lpnjycgkxk34irbib8-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/vq749lr5crcf1yv9vg5938z2dvsfzp9s-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/dh2qb2zspkrvl05z2n89fbdj25zr4503-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/fsr9gm520mn2wirar25rq2hrnp38m857-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/0q2807880a8cv1khag1s8cvrjaxq8sjg-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/kgi262lqy3mc7awrfhg0a86v3pa29jhz-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/vawyn97rb3jcbnwwqxzn9n2psvmjdakp-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/k04ddc8ifqjdviclmd3mv37wxnxhrjn9-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/sc7v0v6yvwhgx2iv8xw3sdrg2yg6ss9c-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/pg2bajsr2izhs389wiidngij84q6q1pi-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/2snfzs4130yphxfl129rgd5047ajfnar-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/s3f9l6ik0xv63f5vg32apfm7ndj7cv84-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/izsk825nlxkq6isj5xw45r9i98jb3cx6-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/s7pa9cmwmnjb89vz4akhhjrz36dvayhq-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/vlncdsma5n6nf4xs42n1c7mf6wsywz28-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/hz9msp935r7l4n8hyvjpivad53bwgfx3-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/gjcshxhjbqnnngbjy3mm4d6qiay0p7j1-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/7mx2kc9bk99c10f2s212sp7al75jqwq4-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/06zf7b38jdbq2psprb8nfwwjy835cs1p-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/2n25hv1r0y3zc45sypb7hr6ca03v1nrp-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/lz2bjkhl5i9rd5j9nrsr018g4f87anm6-rtl8821ce-0-unstable-2025-03-12
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce

  :white_check_mark: 21 packages built:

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
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_14.rtl8821ce)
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

---
### `aarch64-linux`

  :fast_forward: 42 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxKernel.packages.linux_5_10_hardened.rtl8821ce
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxKernel.packages.linux_5_15_hardened.rtl8821ce
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxKernel.packages.linux_6_12.rtl8821ce
- linuxKernel.packages.linux_6_12_hardened.rtl8821ce
- linuxKernel.packages.linux_6_13.rtl8821ce
- linuxKernel.packages.linux_6_13_hardened.rtl8821ce
- linuxKernel.packages.linux_6_14.rtl8821ce
- linuxKernel.packages.linux_6_1_hardened.rtl8821ce
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxKernel.packages.linux_6_6_hardened.rtl8821ce
- linuxKernel.packages.linux_ham.rtl8821ce
- linuxKernel.packages.linux_hardened.rtl8821ce
- linuxKernel.packages.linux_latest_libre.rtl8821ce
- linuxKernel.packages.linux_libre.rtl8821ce
- linuxKernel.packages.linux_lqx.rtl8821ce
- linuxKernel.packages.linux_xanmod.rtl8821ce
- linuxKernel.packages.linux_xanmod_latest.rtl8821ce
- linuxKernel.packages.linux_xanmod_stable.rtl8821ce
- linuxKernel.packages.linux_zen.rtl8821ce
- linuxPackages-libre.rtl8821ce
- linuxPackages.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce
- linuxPackages_5_15_hardened.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce
- linuxPackages_6_12_hardened.rtl8821ce
- linuxPackages_6_13_hardened.rtl8821ce
- linuxPackages_6_1_hardened.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce
- linuxPackages_ham.rtl8821ce
- linuxPackages_hardened.rtl8821ce
- linuxPackages_latest-libre.rtl8821ce
- linuxPackages_latest.rtl8821ce
- linuxPackages_lqx.rtl8821ce
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod_latest.rtl8821ce
- linuxPackages_xanmod_stable.rtl8821ce
- linuxPackages_zen.rtl8821ce
