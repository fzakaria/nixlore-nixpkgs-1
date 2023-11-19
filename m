From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11.open: apply brightness patch
Date: Sun, 19 Nov 2023 16:00:50 +0000
Message-ID: <268495.c1817897075@nixpkgs.nixlore.dev>
In-Reply-To: <268495@nixpkgs.nixlore.dev>
References: <268495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268495#issuecomment-1817897075
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268495` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19.nvidia_x11_stable_open)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open ,linuxPackages_4_19_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open ,linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxPackages_5_15_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open ,linuxPackages_5_15_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxPackages_5_4_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open ,linuxPackages_5_4_hardened.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_beta_open ,linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_6_1_hardened.nvidia_x11_beta_open ,linuxPackages_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_5.nvidia_x11_beta_open (linuxKernel.packages.linux_6_5.nvidia_x11_stable_open)
- linuxPackages_6_5_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_5_hardened.nvidia_x11_beta_open ,linuxPackages_6_5_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_beta_open ,linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open ,linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open ,linuxPackages-libre.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open ,linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open ,linuxPackages_testing_bcachefs.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open ,linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_latest.nvidia_x11_stable_open ,linuxPackages_xanmod_stable.nvidia_x11_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open ,linuxPackages_zen.nvidia_x11_stable_open)
