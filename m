From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tuxedo-drivers
Date: Mon, 26 Feb 2024 21:14:50 +0000
Message-ID: <291669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291669
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The currently-offered [tuxedo-keyboard](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/tuxedo-keyboard/default.nix) driver has been deprecated for a long time - see [here](https://github.com/tuxedocomputers/tuxedo-keyboard/).

The new driver is called `tuxedo-drivers` and is located [here](https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers); also has a GitHub read-only mirror [here](https://github.com/tuxedocomputers/tuxedo-drivers).

Please deprecate all `tuxedo-keyboard` packages and start offering `tuxedo-drivers` instead.

**Metadata**

* homepage URL: https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers
* source URL: https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers
* license: [GPL-3.0+](https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/blob/main/debian/copyright?ref_type=heads)
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291669
