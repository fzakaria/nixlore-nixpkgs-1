From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2024.3 -> 2024.4
Date: Tue, 10 Dec 2024 19:59:06 +0000
Message-ID: <363940.c2532743354@nixpkgs.nixlore.dev>
In-Reply-To: <363940@nixpkgs.nixlore.dev>
References: <363940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363940#issuecomment-2532743354
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363940`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.batman_adv

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_6_12.batman_adv
- linuxKernel.packages.linux_latest_libre.batman_adv
- linuxKernel.packages.linux_libre.batman_adv
- linuxKernel.packages.linux_lqx.batman_adv

  :white_check_mark: 16 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_10_hardened.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_5_15_hardened.batman_adv
- linuxKernel.packages.linux_5_4.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxKernel.packages.linux_6_11.batman_adv
- linuxKernel.packages.linux_6_11_hardened.batman_adv
- linuxKernel.packages.linux_6_1_hardened.batman_adv
- linuxKernel.packages.linux_6_6.batman_adv
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_6_hardened.batman_adv)
- linuxKernel.packages.linux_xanmod.batman_adv
- linuxKernel.packages.linux_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_stable.batman_adv)
- linuxKernel.packages.linux_zen.batman_adv

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.batman_adv
- linuxKernel.packages.linux_lqx.batman_adv
- linuxKernel.packages.linux_xanmod.batman_adv
- linuxKernel.packages.linux_xanmod_latest.batman_adv
- linuxKernel.packages.linux_xanmod_stable.batman_adv
- linuxKernel.packages.linux_zen.batman_adv

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_6_12.batman_adv
- linuxKernel.packages.linux_latest_libre.batman_adv
- linuxKernel.packages.linux_libre.batman_adv

  :white_check_mark: 13 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_10_hardened.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_5_15_hardened.batman_adv
- linuxKernel.packages.linux_5_4.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxKernel.packages.linux_6_11.batman_adv
- linuxKernel.packages.linux_6_11_hardened.batman_adv
- linuxKernel.packages.linux_6_1_hardened.batman_adv
- linuxKernel.packages.linux_6_6.batman_adv
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_6_hardened.batman_adv)
