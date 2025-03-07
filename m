From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decklink: fix build for kernel 6.13
Date: Fri, 07 Mar 2025 10:42:45 +0000
Message-ID: <387352.c2706120915@nixpkgs.nixlore.dev>
In-Reply-To: <387352@nixpkgs.nixlore.dev>
References: <387352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387352#issuecomment-2706120915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 387352`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest-libre.decklink (linuxKernel.packages.linux_latest_libre.decklink)

  :white_check_mark: 5 packages built:

- linuxPackages_latest.decklink (linuxKernel.packages.linux_6_13.decklink)
- linuxPackages_6_13_hardened.decklink (linuxKernel.packages.linux_6_13_hardened.decklink)
- linuxPackages_lqx.decklink (linuxKernel.packages.linux_lqx.decklink)
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
