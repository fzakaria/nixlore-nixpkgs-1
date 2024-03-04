From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.localtimed.enable = true` by itself fails
Date: Mon, 04 Mar 2024 11:35:30 +0000
Message-ID: <293212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293212
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling `services.localtimed.enable = true` isn't enough for localtimed service not to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable localtimed
2. don't enable geoclue
3. switch to new config, service should fail to start.

### Expected behavior
It would make sense if localtimed enabled nescesarry services to run IMO.

### Notify maintainers

@lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240226.548a86b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/nix/store/km3kyvmrh30vsl7wqb1njqv3fylcfq9g-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293212
