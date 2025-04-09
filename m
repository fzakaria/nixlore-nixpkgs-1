From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages.vhba: 20240917 -> 20250329
Date: Wed, 09 Apr 2025 14:11:56 +0000
Message-ID: <397358.c2789880134@nixpkgs.nixlore.dev>
In-Reply-To: <397358@nixpkgs.nixlore.dev>
References: <397358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397358#issuecomment-2789880134
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Reviewed points

- I tried out this pull request in a VM. I was able to load, mount, access files in, unmount and unload a `.iso` file.
- I checked the changelog by doing this:

    ```bash
    cd cdemu-code/
    git log vhba-module-20240917..vhba-module-20250329 vhba-module/
    ```
    Based on that changelog, it doesn’t look like there are any breaking changes in this release, so it should be acceptable for backporting.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397358`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.vhba
- linuxPackages_5_4_hardened.vhba

  :white_check_mark: 20 packages built:

- linuxKernel.packages.linux_5_10.vhba
- linuxPackages_5_10_hardened.vhba (linuxKernel.packages.linux_5_10_hardened.vhba)
- linuxKernel.packages.linux_5_15.vhba
- linuxPackages_5_15_hardened.vhba (linuxKernel.packages.linux_5_15_hardened.vhba)
- linuxKernel.packages.linux_5_4.vhba
- linuxKernel.packages.linux_6_1.vhba
- linuxKernel.packages.linux_6_12.vhba
- linuxPackages_6_12_hardened.vhba (linuxKernel.packages.linux_6_12_hardened.vhba)
- linuxKernel.packages.linux_6_13.vhba
- linuxPackages_6_13_hardened.vhba (linuxKernel.packages.linux_6_13_hardened.vhba)
- linuxPackages_latest.vhba (linuxKernel.packages.linux_6_14.vhba)
- linuxPackages_6_1_hardened.vhba (linuxKernel.packages.linux_6_1_hardened.vhba)
- linuxPackages.vhba (linuxKernel.packages.linux_6_6.vhba)
- linuxPackages_hardened.vhba (linuxPackages_6_6_hardened.vhba)
- linuxPackages_latest-libre.vhba (linuxKernel.packages.linux_latest_libre.vhba)
- linuxPackages-libre.vhba (linuxKernel.packages.linux_libre.vhba)
- linuxPackages_lqx.vhba (linuxKernel.packages.linux_lqx.vhba)
- linuxPackages_xanmod.vhba (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod_latest.vhba (linuxKernel.packages.linux_xanmod_latest.vhba ,linuxPackages_xanmod_stable.vhba)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
