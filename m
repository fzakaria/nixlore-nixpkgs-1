From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] grub2: apply patches for security issues
Date: Wed, 26 Mar 2025 18:06:19 +0000
Message-ID: <390608.c2755351975@nixpkgs.nixlore.dev>
In-Reply-To: <390608@nixpkgs.nixlore.dev>
References: <390608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390608#issuecomment-2755351975
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390608`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 15 packages built:

- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_pvgrub_image
- grub2_xen
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- timeshift
- woeusb
- woeusb-ng
- woeusb-ng.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 12 packages built:

- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- timeshift
- woeusb-ng
- woeusb-ng.dist

---

not exactly sure what that `tests.devShellTools.nixos` thing is, but I only have complaints about missing builders / features in the log, so should be good (?).
