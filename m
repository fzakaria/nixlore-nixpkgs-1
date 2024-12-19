From: "ahdinosaur" <ahdinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cross-compile groff on x86_64 for aarch64
Date: Thu, 19 Dec 2024 11:22:06 +0000
Message-ID: <366505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366505
X-GitHub-Login: ahdinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thanks for nixpkgs! :purple_heart:

I'm new to Nix and trying to cross-compile NixOS for a Raspberry Pi.

I seem to have encountered a failure with the `groff` package. I've made a [minimal flake config](https://github.com/ahdinosaur/nix-example-pi/blob/main/flake.nix) to demonstrate the issue.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use x86_64-linux machine
2. git clone [`ahdinosaur/nix-example-pi`](https://github.com/ahdinosaur/nix-example-pi)
2. `nix build --impure .#vm.test`

## Build log

[log.txt](https://github.com/user-attachments/files/18196947/log.txt)

## Additional context

It's possible my issue is related to a misconfiguration of Nix / NixOS. I've done my best to follow the latest recommendations, but I'm new so it's very possible I missed something or made a mistake.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-0.deb12.4-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(dinosaur): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/dinosaur/channels/nixpkgs`

---

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366505
