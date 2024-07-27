From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homeassistant: aiohttp_fast_zlib: zlib_ng not available, performance degraded
Date: Sat, 27 Jul 2024 10:28:02 +0000
Message-ID: <330377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330377
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Getting the following warning in the home assistant log. It doesn't seem that bad, but still wanted to hear your opinion and see if there's any solution for this.

Logger: aiohttp_fast_zlib
Bron: components/http/__init__.py:201
Eerst voorgekomen: 23 juli 2024 om 22:46:45 (1 gebeurtenissen)
Laatst gelogd: 23 juli 2024 om 22:46:45
zlib_ng and isal are not available, falling back to zlib, performance will be degraded.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Do a fresh install of home-assistant.
2. Go through the initial setup flow.

### Expected behavior

Dependencies are included by default.

### Additional context

https://github.com/mindavi/nixos-configuration/tree/master/machines/aqua/modules/home-assistant.nix

### Notify maintainers

@fabaff @mweinelt @dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

TBD, now on my phone looking at the home-assistant UI. But in general, running unstable at a recent channel update (<5d ago). See also the linked config which is flake-based.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330377
