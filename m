From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/image/repart: Broken variable `sectorSize`
Date: Sun, 24 Nov 2024 14:52:28 +0000
Message-ID: <358729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358729
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
I try to develop an ISO with `systemd repart` but using a sectorSize of 4096 breaks, so that no vaild GPT filesystem gets build.
## Steps To Reproduce

Steps to reproduce the behavior:

1. [mirror my fork of nixpkgs](https://github.com/makuru-dd/nixpkgs/blob/master)
2. uncomment `sectorSize` variable.
3. build it with `nix build -L --print-out-paths .#nixosConfigurations.`your config you want to input here`.config.system.build.image`

## Expected behavior
That it builds a valid GPT Partition Table
## Additional context
https://github.com/makuru-dd/nixpkgs/blob/master/nixos/modules/virtualisation/lyratris-image.nix

## Notify maintainers

@nikstur @WilliButz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358729
