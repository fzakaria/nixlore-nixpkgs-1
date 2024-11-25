From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Mon, 25 Nov 2024 12:08:48 +0000
Message-ID: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

wyoming-openwakeword started to crash with SIGILL.

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p wyoming-openwakeword --run wyoming-openwakeword
2. `/tmp/nix-shell-271961-0/rc: line 3: 277326 Illegal instruction     (core dumped) wyoming-openwakeword`

## Expected behavior

No crashes

## Screenshots

## Additional context

- [Stacktrace](https://github.com/user-attachments/files/17902637/openwakeword.log)
- [Core dump](https://github.com/user-attachments/files/17902647/openwakeword.dmp.gz)

## Metadata
```
- system: `"x86_64-linux"`
- host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11beta709319.20e70feebfdb`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"home-manager-24.11.tar.gz, nixos-24.11-small, nixos-unstable"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358973
