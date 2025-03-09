From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-i2c: init at 0-unstable-2024-12-16
Date: Sun, 09 Mar 2025 12:29:46 +0000
Message-ID: <371679.c2708832956@nixpkgs.nixlore.dev>
In-Reply-To: <371679@nixpkgs.nixlore.dev>
References: <371679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371679#issuecomment-2708832956
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371679`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.amdgpu-i2c
- linuxKernel.packages.linux_5_10_hardened.amdgpu-i2c
- linuxKernel.packages.linux_5_15.amdgpu-i2c
- linuxKernel.packages.linux_5_15_hardened.amdgpu-i2c
- linuxKernel.packages.linux_5_4.amdgpu-i2c
- linuxKernel.packages.linux_5_4_hardened.amdgpu-i2c
- linuxKernel.packages.linux_latest_libre.amdgpu-i2c
- linuxKernel.packages.linux_libre.amdgpu-i2c
- linuxPackages-libre.amdgpu-i2c
- linuxPackages_5_10_hardened.amdgpu-i2c
- linuxPackages_5_15_hardened.amdgpu-i2c
- linuxPackages_5_4_hardened.amdgpu-i2c
- linuxPackages_latest-libre.amdgpu-i2c

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_6_1.amdgpu-i2c
- linuxKernel.packages.linux_6_11.amdgpu-i2c
- linuxPackages_6_11_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_11_hardened.amdgpu-i2c)
- linuxPackages.amdgpu-i2c (linuxKernel.packages.linux_6_12.amdgpu-i2c)
- linuxPackages_hardened.amdgpu-i2c (linuxPackages_6_12_hardened.amdgpu-i2c)
- linuxPackages_latest.amdgpu-i2c (linuxKernel.packages.linux_6_13.amdgpu-i2c)
- linuxPackages_6_13_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_13_hardened.amdgpu-i2c)
- linuxPackages_6_1_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_1_hardened.amdgpu-i2c)
- linuxKernel.packages.linux_6_6.amdgpu-i2c
- linuxPackages_6_6_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_6_hardened.amdgpu-i2c)
- linuxPackages_lqx.amdgpu-i2c (linuxKernel.packages.linux_lqx.amdgpu-i2c)
- linuxPackages_xanmod.amdgpu-i2c (linuxKernel.packages.linux_xanmod.amdgpu-i2c)
- linuxPackages_xanmod_latest.amdgpu-i2c (linuxKernel.packages.linux_xanmod_latest.amdgpu-i2c, linuxPackages_xanmod_stable.amdgpu-i2c)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)

---
### `aarch64-linux`

  :fast_forward: 23 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.amdgpu-i2c
- linuxKernel.packages.linux_5_10_hardened.amdgpu-i2c
- linuxKernel.packages.linux_5_15.amdgpu-i2c
- linuxKernel.packages.linux_5_15_hardened.amdgpu-i2c
- linuxKernel.packages.linux_5_4.amdgpu-i2c
- linuxKernel.packages.linux_5_4_hardened.amdgpu-i2c
- linuxKernel.packages.linux_latest_libre.amdgpu-i2c
- linuxKernel.packages.linux_libre.amdgpu-i2c
- linuxKernel.packages.linux_lqx.amdgpu-i2c
- linuxKernel.packages.linux_xanmod.amdgpu-i2c
- linuxKernel.packages.linux_xanmod_latest.amdgpu-i2c
- linuxKernel.packages.linux_xanmod_stable.amdgpu-i2c
- linuxKernel.packages.linux_zen.amdgpu-i2c
- linuxPackages-libre.amdgpu-i2c
- linuxPackages_5_10_hardened.amdgpu-i2c
- linuxPackages_5_15_hardened.amdgpu-i2c
- linuxPackages_5_4_hardened.amdgpu-i2c
- linuxPackages_latest-libre.amdgpu-i2c
- linuxPackages_lqx.amdgpu-i2c
- linuxPackages_xanmod.amdgpu-i2c
- linuxPackages_xanmod_latest.amdgpu-i2c
- linuxPackages_xanmod_stable.amdgpu-i2c
- linuxPackages_zen.amdgpu-i2c

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_6_1.amdgpu-i2c
- linuxKernel.packages.linux_6_11.amdgpu-i2c
- linuxPackages_6_11_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_11_hardened.amdgpu-i2c)
- linuxPackages.amdgpu-i2c (linuxKernel.packages.linux_6_12.amdgpu-i2c)
- linuxPackages_hardened.amdgpu-i2c (linuxPackages_6_12_hardened.amdgpu-i2c)
- linuxPackages_latest.amdgpu-i2c (linuxKernel.packages.linux_6_13.amdgpu-i2c)
- linuxPackages_6_13_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_13_hardened.amdgpu-i2c)
- linuxPackages_6_1_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_1_hardened.amdgpu-i2c)
- linuxKernel.packages.linux_6_6.amdgpu-i2c
- linuxPackages_6_6_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_6_hardened.amdgpu-i2c)
