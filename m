From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xonsh no longer start
Date: Thu, 04 Apr 2024 05:49:35 +0000
Message-ID: <301444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301444
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a recent `nixos-unstable` update, xonsh is no longer able to launch.
```
Traceback (most recent call last):
  File "/nix/store/ghr6zvrvjcww884wrcj0pimmpjs2kx61-xonsh-0.15.1/bin/xonsh", line 5, in <module>
    from xonsh.main import main
ModuleNotFoundError: No module named 'xonsh'
```
### Steps To Reproduce
Launch `xonsh`

### Expected behavior
Xonsh should start without issue

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I've found a change of python env that reached `nixos-unstable` recently (https://github.com/NixOS/nixpkgs/pull/297628). Perhaps it is the change that breaks xonsh.

### Notify maintainers
@AndersonTorres

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22-xanmod1, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301444
