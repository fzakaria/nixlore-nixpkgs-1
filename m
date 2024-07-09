From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fava
Date: Tue, 09 Jul 2024 21:49:04 +0000
Message-ID: <325945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325945
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fava

### Build log
```
error: builder for '/nix/store/v7fvpx477mapij2p71pivvyh2bjblfml-fava-1.27.3.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'fava-1.27.3.dist-info/top_level.txt'
       > adding 'fava-1.27.3.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built fava-1.27.3-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for fava-1.27.3-py3-none-any.whl
       >   - beancount<3,>=2.3.5 not satisfied by version 3.0.0
       For full logs, run 'nix log /nix/store/v7fvpx477mapij2p71pivvyh2bjblfml-fava-1.27.3.drv'.
```
### Additional context

There is a newer upstream release tag but it seems to still require beancount 2.3.6

### Notify maintainers

@bhipple

### Metadata

NixOS Unstable via flakes.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325945
