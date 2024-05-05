From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plymouth 24.004.60 segmentation fault
Date: Sun, 05 May 2024 12:46:22 +0000
Message-ID: <309259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309259
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When inputting an LUKS password, and you wait ~30 seconds, the system becomes unresponsive.

The logs shown an core dump and that `the root account is locked`?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot
2. Don't input an password on plymouth
3. Wait ~30 seconds
4. System becomes unresponsive

### Expected behavior
`plymouth` should not crash

### Additional context
This could be related to something else, like why is the root account locked after some time on the LUKS password screen?

### Notify maintainers

@cillianderoiste 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[jh-devv@lumi:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309259
