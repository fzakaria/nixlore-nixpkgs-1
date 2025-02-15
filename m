From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8821ce: unstable-2024-03-26 -> unstable-2025-02-08 and refactor
Date: Sat, 15 Feb 2025 18:05:34 +0000
Message-ID: <380360.c2661028274@nixpkgs.nixlore.dev>
In-Reply-To: <380360@nixpkgs.nixlore.dev>
References: <380360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380360#issuecomment-2661028274
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 380360`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13347243481

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-380360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9dy5xfdcwwmahs3j9q3xpqib9csf7w7i-rtl8821ce-5.10.234-unstable-2025-02-08 \
  /nix/store/s8vclcvz7cjq5jik71f912gdyqp4cwrq-rtl8821ce-5.15.178-unstable-2025-02-08 \
  /nix/store/vxxmx3zhcvpajvx683g5nfyw96mf1yv5-rtl8821ce-5.4.290-unstable-2025-02-08 \
  /nix/store/zs3axkgrxsgizk7zb7ghiv6hjiwb2jzz-rtl8821ce-6.1.128-unstable-2025-02-08 \
  /nix/store/1wlkhby5qxla7k4q78xycjm1mhg9zjyw-rtl8821ce-6.11.11-unstable-2025-02-08 \
  /nix/store/qsq4cwm1kwwdg8kh8p37fn5pq6wr3qfk-rtl8821ce-6.6.77-unstable-2025-02-08 \
  /nix/store/pzjmxh39bxqm2hh6wdwzw4f7bna76rxy-rtl8821ce-6.12.13-unstable-2025-02-08 \
  /nix/store/ix5ws8fnw3462m3qam7c1bh6q086l3na-rtl8821ce-6.12.13-unstable-2025-02-08 \
  /nix/store/s8ma3kkmh6kmlacymwa51av4sms930l8-rtl8821ce-5.10.234-unstable-2025-02-08 \
  /nix/store/vcxasm37ri6fyw3bq3wacpgdab5f3b4p-rtl8821ce-5.15.178-unstable-2025-02-08 \
  /nix/store/d8mg9jvrk20brrzwmcl5jj1303v9m5mq-rtl8821ce-6.11.11-unstable-2025-02-08 \
  /nix/store/rgc9gwm57b3pckqksfq1in271ms1yvhi-rtl8821ce-6.1.128-unstable-2025-02-08 \
  /nix/store/ykdb3q7nyx00ck3v2ycc6j746p3x3nfn-rtl8821ce-6.6.75-unstable-2025-02-08 \
  /nix/store/wanxw6dnrh5wrgvh598ydnnqk3cqbq4d-rtl8821ce-6.12.12-unstable-2025-02-08 \
  /nix/store/ssv4g1aplrnq5nvmbbrhqcsv7n6l0wrb-rtl8821ce-6.13.2-unstable-2025-02-08 \
  /nix/store/wrfya5g36rg8524qvmhbbmnbrfd9r46q-rtl8821ce-6.13.2-unstable-2025-02-08 \
  /nix/store/rbc6l1l319700bfldmzm655w5ggdb8hc-rtl8821ce-6.12.10-unstable-2025-02-08 \
  /nix/store/myq3bv6gikb83fb7i7cprr0bzbbrbkm0-rtl8821ce-6.12.13-unstable-2025-02-08 \
  /nix/store/n44iy1shxq9xgakqamikcakrf9irnsll-rtl8821ce-6.13.1-unstable-2025-02-08
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce

  :white_check_mark: 19 packages built:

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
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce, linuxPackages_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
