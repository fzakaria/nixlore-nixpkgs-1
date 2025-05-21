From: "svenssonaxel" <svenssonaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libfaketime: Cannot find glibc 2.38
Date: Wed, 21 May 2025 09:59:11 +0000
Message-ID: <409351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409351
X-GitHub-Login: svenssonaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Cannot find correct glibc versions

### Steps to reproduce

Install nix on Debian 12.10, then
```sh
$ nix run .#libfaketime 'today 01:00' date
date: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/yy9ziw8kxzr02k9jq5bch16x2ld4bb0m-libfaketime-0.9.10/lib/libfaketime.so.1)
$ echo $?
1
```

### Expected behaviour

The date program is executed in such a way that it will see 1 AM as the system time.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-28-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source`


### Notify maintainers

@bjornfor


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409351
