From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `switch-to-configuration-ng` doesn't work when lustrating non NixOS
Date: Fri, 06 Dec 2024 16:11:00 +0000
Message-ID: <362476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362476
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `switch-to-configuration-ng` doesn't work when lustrating non NixOS

## Steps To Reproduce

1. Have a different distribution
2. Install nix
3. Build a system with switch-to-configuration-ng
4. `> /etc/NIXOS /etc/NIXOS_LUSTRATE`
5. `/nix/var/nix/profiles/system/bin/switch-to-configuration boot`

(documentation about lustrate: https://nixos.org/manual/nixos/stable/#sec-installing-from-other-distro )

## Expected behavior

`switch-to-configuration-ng` should install the bootloader to boot NixOS.  But instead it fails with
```
# /nix/var/nix/profiles/system/bin/switch-to-configuration boot
This is not a NixOS installation!
```
When setting `system.switch.enableNg` to  `false` this works.

## Notify maintainers

@jmbaur

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362476
