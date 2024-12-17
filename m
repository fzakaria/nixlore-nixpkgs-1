From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Tue, 17 Dec 2024 08:06:09 +0000
Message-ID: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another attempt at 62f30634 after the original change was reverted in 0d85bf0e because NetworkManager and other tests were broken.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested via:
  - [x] `nixosTests.networking.scripted`
  - [x] `nixosTests.networking.networkd`
  - [x] `nixosTests.networking.networkmanager`
  - [x] `nixosTests.connman` (fails, unrelated)
  - [x] `nixosTests.wpa_supplicant`
  - [x] `nixosTests.ipv6`
  - [x] `nixosTests.nat`
  - [x] `nixosTests.acme`
  - [x] `nixosTests.custom-ca`
  - [x] `nixosTests.bittorrent`
  - [x] `nixosTests.printing-service`
  - [x] `nixosTests.printing-socket`
  - [x] `nixosTests.printing-service-notcp`
  - [x] `nixosTests.printing-socket-notcp`
  - [x] `nixosTests.openssh`
  - [x] `nixosTests.libreswan`
  - [x] `nixosTests.libreswan-nat`
  - [x] `nixosTests.privoxy`
  - [x] `nixosTests.jool`
  - [x] `nixosTests.tayga`
  - [x] `nixosTests.magnetico`
  - [x] `nixosTests.dnsdist`
  - [x] `nixosTests.gnupg`
  - [x] `nixosTests.nginx`
  - [x] `nixosTests.caddy`
  - [x] `nixosTests.searx`
  - [x] `nixosTests.gitea`
  - [x] `nixosTests.nfs3` (fails, unrelated?)
  - [x] `nixosTests.nfs4`
  - [x] `nixosTests.samba`
  - [x] `nixosTests.fail2ban`
  - [x] `nixosTests.plasma5`
  - [x] `nixosTests.plasma6`
  - [x] `nixosTests.gnome`
  - [x] `nixosTests.gnome-xorg`

- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365809
base-commit: 746b3fd40a39441a8501781870c04b7bb301b6f7
