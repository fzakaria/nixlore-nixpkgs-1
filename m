From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 18:01:35 +0000
Message-ID: <343038.c2361845031@nixpkgs.nixlore.dev>
In-Reply-To: <343038@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#issuecomment-2361845031
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.msi-ec
- linuxKernel.packages.linux_4_19_hardened.msi-ec
- linuxKernel.packages.linux_5_10.msi-ec
- linuxKernel.packages.linux_5_10_hardened.msi-ec
- linuxKernel.packages.linux_5_15.msi-ec
- linuxKernel.packages.linux_5_15_hardened.msi-ec
- linuxKernel.packages.linux_5_4.msi-ec
- linuxKernel.packages.linux_5_4_hardened.msi-ec
- linuxKernel.packages.linux_6_1.msi-ec
- linuxKernel.packages.linux_6_1_hardened.msi-ec

  2 packages failed to build:

- linuxKernel.packages.linux_6_11.msi-ec
- linuxKernel.packages.linux_latest_libre.msi-ec

  8 packages built:

- linuxKernel.packages.linux_6_10.msi-ec
- linuxKernel.packages.linux_6_6.msi-ec
- linuxKernel.packages.linux_hardened.msi-ec (linuxKernel.packages.linux_6_6_hardened.msi-ec)
- linuxKernel.packages.linux_libre.msi-ec
- linuxKernel.packages.linux_lqx.msi-ec
- linuxKernel.packages.linux_xanmod.msi-ec
- linuxKernel.packages.linux_xanmod_latest.msi-ec (linuxKernel.packages.linux_xanmod_stable.msi-ec)
- linuxKernel.packages.linux_zen.msi-ec
