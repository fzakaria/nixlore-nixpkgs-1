From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.ssh: Support encrypted bcachefs remote unlocking
Date: Mon, 26 Feb 2024 09:17:09 +0000
Message-ID: <291529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291529
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I added a workaround script for bcachefs remote unlocking to https://wiki.nixos.org/wiki/Remote_LUKS_Unlocking

But it is not yet supported like LUKS unlocking with the helper script /bin/cryptsetup-askpass

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291529
