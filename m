From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc: missing standard library documentation
Date: Sat, 10 May 2025 15:06:05 +0000
Message-ID: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since somewhere in staging-next 2025-03-03, the standard library documentation is missing from `rustc.doc`.

### Steps to reproduce

Run the commands:
```
nix-build -A rustc.doc
stat result-doc/share/doc/docs/html/std
```
The following error appears (because the documentation is not there):
```
stat: cannot statx 'result-doc/share/doc/docs/html/std': No such file or directory
```

### Expected behaviour

The documentation exists.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Before the merge of staging-next 2025-03-03, the documentation was present as expected.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05pre796699.dda3dcd3fe03`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [censored]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jdb3zwjn0l2gabmb3r01mr8sk5mfgxa6-lix-2.94.0-pre-20250509_dcb0a97000d5/share`
 - nixpkgs: `/nix/store/x5q273wlnbk6dzk3r85vqxx7wpd071qm-nixpkgs`

### Notify maintainers

@Havvy @figsoda @Mic92 @tjni @winterqt @zowoq 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405914
