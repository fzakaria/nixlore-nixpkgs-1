From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8821ce: 0-unstable-2025-02-08 -> 0-unstable-2025-03-12 and add updateScript
Date: Wed, 12 Mar 2025 10:01:21 +0000
Message-ID: <389175.c2717317442@nixpkgs.nixlore.dev>
In-Reply-To: <389175@nixpkgs.nixlore.dev>
References: <389175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389175#issuecomment-2717317442
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389175`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13808136174

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389175-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cfqrj9d04m9vaqr7469hlny77kmfxh6z-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/jmnqzhp9hc1fdi804cp7h88s16x4y244-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/fscma6lhpjrjqymnhi1p6c6cvvb4ml6z-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/dqbchk5n0aikwkx5hiy1g6p6c0pmwnl6-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/iprdzknzymra38yb0nc14vsy04lafcnh-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/pz6vs8n7lqnxk5ms3y1hkc57386mckp3-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/rs61zz9vpvpbz9sb0p63pxh31ps29kwl-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/sb4rgzxvapdax0p0nynx3rkb2fwan16b-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/q7gvxsapgxqifmhwjmrpxz2xf6hbl9gj-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/h301z1crm5sx4n5rvc3jc3adbc1zwbal-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/83hhr614gy8fvxglrz2qish9553gdzii-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/jsf1dw0nskxig734kfsaaq012n2l42sy-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/qa7wzigw6hylvf8rw42ir1cs14pv9n24-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/pxg6pcm8swdch83npqr5jx1szg65ddjr-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/7yjvz2vnkfy32vn316np2j6da8ar2128-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/jvl5jh826iky01d0zqnn74z0vgh3zn6d-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/ykrs6ln8akfcasxy5amzmnwmrfh989rq-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/yz9bzlbvirn35i1qpmf4mx29w8nc0dsb-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/gv8v85i2l9dvr07vj7rd54jg9syyfyi2-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/4iyyi20i2ll882n3mcingz3zbl2pr3b2-rtl8821ce-0-unstable-2025-03-12 \
  /nix/store/jjmyf82qa0pbrjkv1inkxgyw81ykl1x9-rtl8821ce-0-unstable-2025-03-12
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
- linuxKernel.packages.linux_6_11.rtl8821ce
- linuxPackages_6_11_hardened.rtl8821ce (linuxKernel.packages.linux_6_11_hardened.rtl8821ce)
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_12.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_6_12_hardened.rtl8821ce)
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_13.rtl8821ce)
- linuxPackages_6_13_hardened.rtl8821ce (linuxKernel.packages.linux_6_13_hardened.rtl8821ce)
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
