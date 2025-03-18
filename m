From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] grub2: apply patches for security issues
Date: Tue, 18 Mar 2025 19:38:44 +0000
Message-ID: <390608.c2734519806@nixpkgs.nixlore.dev>
In-Reply-To: <390608@nixpkgs.nixlore.dev>
References: <390608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390608#issuecomment-2734519806
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks as good (or as bad depending how you see it...) than on master, nixpkgs-review shows no failure and `grub2.tests` are passing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390608`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_pvgrub_image
- grub2_xen
- os-prober
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- timeshift
- woeusb
- woeusb-ng
- woeusb-ng.dist
