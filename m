From: "alembiq" <alembiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: molly-guard does not intercept reboot/shutdown/halt/....
Date: Fri, 15 Nov 2024 16:35:30 +0000
Message-ID: <356218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356218
X-GitHub-Login: alembiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have `molly-guard` installed, but it does not intercept reboot/shutdown/halt/... when I enter these commands into terminal, they're executed instead of me being asked for hostname to confirm I'm on the right machine. 

## Steps To Reproduce

Steps to reproduce the behavior:

1. terminal: `reboot`
2. machine reboots

## Expected behavior

1. terminal: `reboot`
2. user is asked to write hostname
3a. if correct - machine reboots
3b. if incorrect - machine does nothing

## Additional context
```
which {halt,reboot,shutdown}
/etc/profiles/per-user/charles/bin/halt
/etc/profiles/per-user/charles/bin/reboot
/etc/profiles/per-user/charles/bin/shutdown
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source
```
## Notify maintainers

@DerTim1 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356218
