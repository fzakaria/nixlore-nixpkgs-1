From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dynamicBoost option breaks nixos-rebuild switch when new kernel comes out
Date: Fri, 13 Dec 2024 18:26:26 +0000
Message-ID: <364986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364986
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

dynamic boost option doesn't work until reboot upon installing a new nvidia driver

## Steps To Reproduce

Steps to reproduce the behavior:

1. new nixos install no nvidia drivers installed *or new driver*
2. enable dynamic boost
3. nvidia-powerd service crashes "nixos systemd[1]: Failed to start nvidia-powerd service."
4. nixos rebuild fails

## Expected behavior

i dont have rebuild with the option off and restart and rebuild with option on to work

## Screenshots

## Additional context

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source`

## Notify maintainers

@Gerg-L

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364986
