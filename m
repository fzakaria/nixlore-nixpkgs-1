From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `networking.dhcpd.runHooks` is not working
Date: Sun, 03 Mar 2024 23:55:35 +0000
Message-ID: <293116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293116
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`dhcpd` should execute a hook, but it doesn't. The generated config file does not have any references to the code in `runHook`;

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `networking.dhcpd.runHooks`
2. Run dhcpd
3. Note that the script did not run

### Expected behavior
`dhcpd` will execute this hook

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
No trace of the code from in `networking.dhcpd.runHooks`
libexec/dhcpcd-hooks
libexec/dhcpcd-run-hooks
dhcpcd.conf

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
* nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.8, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293116
