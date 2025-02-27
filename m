From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] linuxPackages.rtl8821ce: unstable-2024-03-26 -> unstable-2025-02-08 and refactor
Date: Thu, 27 Feb 2025 19:12:32 +0000
Message-ID: <382972.c2688873941@nixpkgs.nixlore.dev>
In-Reply-To: <382972@nixpkgs.nixlore.dev>
References: <382972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382972#issuecomment-2688873941
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382972`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13573549986

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wn7461b92iacpmig62mga5zccgd2ak9a-rtl8821ce-5.10.234-unstable-2025-02-08 \
  /nix/store/cfk9rp1w4757m80bxp4i6v9mym269qvz-rtl8821ce-5.10.233-unstable-2025-02-08 \
  /nix/store/ms0ji8sijc2x3hvd97g6ln8566ggrn0d-rtl8821ce-5.15.178-unstable-2025-02-08 \
  /nix/store/f3qdqg4jb1mfrhzm19h56clp9hzg5gpv-rtl8821ce-5.15.176-unstable-2025-02-08 \
  /nix/store/lzahr8nzdnmc2mknj099gjgh6327wjky-rtl8821ce-5.4.290-unstable-2025-02-08 \
  /nix/store/52rzak1wqqzcb619ic6l7nacbizm5n5q-rtl8821ce-6.1.129-unstable-2025-02-08 \
  /nix/store/8qbq1zbnkvr0x0bp227agf3i3snl2zqz-rtl8821ce-6.11.11-unstable-2025-02-08 \
  /nix/store/d0k92w7qmd486l5p9mswnrks6db6hsgi-rtl8821ce-6.11.11-unstable-2025-02-08 \
  /nix/store/y9jp9qf5ligqmh2ylnnd5svxbm7s9sw8-rtl8821ce-6.12.16-unstable-2025-02-08 \
  /nix/store/vzb40h0kb0s56d7l44icykd7fa5cjkv7-rtl8821ce-6.12.10-unstable-2025-02-08 \
  /nix/store/iqg526xli04qkr80hhflx3c92wdxgq45-rtl8821ce-6.13.4-unstable-2025-02-08 \
  /nix/store/bprajir78kqhciq1dayajdxwlmvkmf08-rtl8821ce-6.1.126-unstable-2025-02-08 \
  /nix/store/w9q5w5v05lk5gdkykc8sw1nih8abqkbm-rtl8821ce-6.6.79-unstable-2025-02-08 \
  /nix/store/k6rsdxmk1164gig49rfhwnjk5w11q5ip-rtl8821ce-6.6.73-unstable-2025-02-08 \
  /nix/store/z65yr6isf3idyrvgnygmjpb140gy6zpr-rtl8821ce-6.13.4-unstable-2025-02-08 \
  /nix/store/fwnbib2rimc8w3wjzkgjslqgmma4iwi4-rtl8821ce-6.6.79-unstable-2025-02-08 \
  /nix/store/4r275cwpyfdj8mw312xaxq4xs6c19ch6-rtl8821ce-6.12.10-unstable-2025-02-08 \
  /nix/store/q6cn9jns8vmhzpsbk0w2x0hwxzq3jf9b-rtl8821ce-6.12.15-unstable-2025-02-08 \
  /nix/store/h7h0zc4s9pw4ffq2zms1cjvjhgfpkhik-rtl8821ce-6.12.10-unstable-2025-02-08
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821ce

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxKernel.packages.linux_5_10_hardened.rtl8821ce
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxKernel.packages.linux_5_15_hardened.rtl8821ce
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxKernel.packages.linux_6_11.rtl8821ce
- linuxKernel.packages.linux_6_11_hardened.rtl8821ce
- linuxKernel.packages.linux_6_12.rtl8821ce
- linuxKernel.packages.linux_6_12_hardened.rtl8821ce
- linuxKernel.packages.linux_6_13.rtl8821ce
- linuxKernel.packages.linux_6_1_hardened.rtl8821ce
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxKernel.packages.linux_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxKernel.packages.linux_latest_libre.rtl8821ce
- linuxKernel.packages.linux_libre.rtl8821ce
- linuxKernel.packages.linux_lqx.rtl8821ce
- linuxKernel.packages.linux_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxKernel.packages.linux_xanmod_stable.rtl8821ce)
- linuxKernel.packages.linux_zen.rtl8821ce
