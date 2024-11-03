From: "thbemme" <thbemme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: oterm dependency failure for aiosql
Date: Sun, 03 Nov 2024 10:02:20 +0000
Message-ID: <353327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353327
X-GitHub-Login: thbemme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *ollama*
2. error while checking depedencies for *oterm*

### Build log
```
error: builder for '/nix/store/kkbsxxs0gk9bzzpvr2757hr0w27mlpq0-oterm-0.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/oterm-0.4.2...OK
       > Repacking wheel as ./oterm-0.4.2-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for oterm-0.4.2-py3-none-any.whl
       >   - aiosql<11.0,>=10.4 not satisfied by version 12.2
```
### Additional context

Error appears for *oterm* unstable

### Notify maintainers

@abysssol

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.05 (Uakari), 24.05.20241030.080166c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ylrrz211xgjzkcpyiafpq9y2yws7fyah-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353327
