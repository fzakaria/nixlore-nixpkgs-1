From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xone: 0.3-unstable-2024-04-25 -> 0.3-unstable-2024-12-23; switch to dlundqvist fork, drop patches for newer kernels, add 'fazzi' as maintainer
Date: Tue, 25 Mar 2025 16:08:15 +0000
Message-ID: <384828.c2751785078@nixpkgs.nixlore.dev>
In-Reply-To: <384828@nixpkgs.nixlore.dev>
References: <384828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384828#issuecomment-2751785078
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384828`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14064254305

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone
- linuxPackages_5_10_hardened.xone
- linuxPackages_5_4_hardened.xone

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)
- linuxKernel.packages.linux_6_1.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_12.xone)
- linuxPackages_hardened.xone (linuxPackages_6_12_hardened.xone)
- linuxKernel.packages.linux_6_13.xone
- linuxPackages_6_13_hardened.xone (linuxKernel.packages.linux_6_13_hardened.xone)
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_14.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxKernel.packages.linux_6_6.xone
- linuxPackages_6_6_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxPackages_ham.xone (linuxKernel.packages.linux_ham.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)

---
### `aarch64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_xanmod.xone
- linuxKernel.packages.linux_xanmod_latest.xone
- linuxKernel.packages.linux_xanmod_stable.xone
- linuxKernel.packages.linux_zen.xone
- linuxPackages_5_10_hardened.xone
- linuxPackages_5_4_hardened.xone
- linuxPackages_lqx.xone
- linuxPackages_xanmod.xone
- linuxPackages_xanmod_latest.xone
- linuxPackages_xanmod_stable.xone
- linuxPackages_zen.xone

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)
- linuxKernel.packages.linux_6_1.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_12.xone)
- linuxPackages_hardened.xone (linuxPackages_6_12_hardened.xone)
- linuxKernel.packages.linux_6_13.xone
- linuxPackages_6_13_hardened.xone (linuxKernel.packages.linux_6_13_hardened.xone)
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_14.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxKernel.packages.linux_6_6.xone
- linuxPackages_6_6_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxPackages_ham.xone (linuxKernel.packages.linux_ham.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
