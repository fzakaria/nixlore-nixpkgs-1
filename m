From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: 0-unstable-2025-03-12 -> 0-unstable-2025-03-31
Date: Mon, 31 Mar 2025 14:54:06 +0000
Message-ID: <394937.c2766498355@nixpkgs.nixlore.dev>
In-Reply-To: <394937@nixpkgs.nixlore.dev>
References: <394937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394937#issuecomment-2766498355
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394937`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14173904988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394937-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4j8dsavjh8234jkqiwalshgjb0c9rrv3-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/lghgdr7qjvx3rhw0zs8a0xd88z2dcq4p-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/bysl5k4csg815sr5smf4y2yxixs18zfz-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/0b91rsznzf0gmsvwm4nm18n00a83dw2a-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/kcjpb3qbmk93xixmhjbvyqb79ifal8ij-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/3bs0v6i923dykd9nm7dzafqrmxacc36n-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/0swp5a5922r1a3iy7r9gcczihav6rkxa-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/spa9qsw66cs5pf2wp3m10gvmwcxy2skb-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/d83saxs8z06hywz45pjizk2yp9mw93rq-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/f950a0x2cwf28dmhibdhyy113li2vy2j-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/02zffi604mi3k7dxaxz0klkvfci45fqm-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/20003qhsj37nhwmkisrcrqk0zwyprgjw-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/w29kng7gfs4ykdqap57f2rj3l2cycnzx-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/bcv9zsvij6sp5gw5z7kixa9x37b7ajrn-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/damic3d0nydyycxmc2238dv6c5dsqi40-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/4kw4hh4w3cxbpqzlphkp9k04zv3g00iz-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/j4mrwh76vw96y59qnwnrvqrf39cba80d-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/g4irniqb8q8369lm00988q36i6n237kv-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/sczpw621xycsqj9k2vwbqhphpbrxi4q2-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/ripwcdg9ii1xiqf5fiqjyqczxv69px5y-rtl8821ce-0-unstable-2025-03-31 \
  /nix/store/ixqpcamy2md7pgpjnymr63qhz1h2iav7-rtl8821ce-0-unstable-2025-03-31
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
