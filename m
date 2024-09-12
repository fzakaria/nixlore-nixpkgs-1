From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UKI direct boot
Date: Thu, 12 Sep 2024 09:54:15 +0000
Message-ID: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently NixOS lets to load UKI only with systemd-boot, there's no alternative to the [virt-firmware's kernel-install hook](https://gitlab.com/kraxel/virt-firmware/-/blob/master/systemd/99-uki-uefi-setup.install?ref_type=heads) that users of e.g. Fedora can use to have boot entries directly in the UEFI boot menu.

### Steps to reproduce

1. Try to build a UKI

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-cachyos, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/static/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341357
