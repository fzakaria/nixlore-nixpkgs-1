From: "aquada" <aquada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backrest: SSH executable not found when adding a repo
Date: Thu, 03 Jul 2025 08:22:56 +0000
Message-ID: <422004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422004
X-GitHub-Login: aquada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[unknown] command "/home/dan/.local/share/backrest/restic cat config -o sftp.args=-oBatchMode=yes" failed: exit status 1
Output:
Fatal: unable to open repository at sftp://192.168.0.221:/test: exec: "ssh": executable file not found in $PATH


Platform Info

    NixOS (unstable) Linux
    Backrest Version 1.8.1

Additional context
Installed from NixOS package
Same issue as described here https://github.com/garethgeorge/backrest/issues/50#issue-2082796028 and [here](https://github.com/garethgeorge/backrest/issues/832#issuecomment-3025863078)

### Steps to reproduce

Add repo
    Fill in details with any SFTP server
    Click on Test Configuration
    See error


### Expected behaviour

Repo should add without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"                     
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11pre823481.3016b4b15d13`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(dan): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/l9fdfiyxfnrsmahvdwqrc5lmqxkkv0l0-nixos/nixos`

```

### Notify maintainers


@interdependence 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/422004
