From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iso-image: can't nixos-rebuild switch. Failed to install bootloader
Date: Wed, 25 Sep 2024 22:08:07 +0000
Message-ID: <344535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344535
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In the live CD environment, we include an `/etc/nixos/configuration.nix` file for convenience so you can edit it and `nixos-rebuild` to get some changes in the live environment (as long as they don't require a reboot). This works if you use `nixos-rebuild test`, but with `nixos-rebuild switch` you get `Failed to install bootloader` and the configuration doesn't take effect. This is a minor issue, because `nixos-rebuild test` does indeed still work. But `test` is knowledge that many brand new users won't have, so allowing `switch` to work (like I'm pretty sure it used to, though it's been years since I would have tested) would be very nice.

### Expected behavior
Edit `/etc/nixos/configuartion.nix` in the live CD environment, and `nixos-rebuild switch` should work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344535
