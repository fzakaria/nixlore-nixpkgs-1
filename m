From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvdauthor
Date: Fri, 20 Jun 2025 21:27:18 +0000
Message-ID: <418548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418548
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- `git checkout master` (5718122f9711a384ba6b0482f7e765e92bb1a852)
- `nix-build -A dvdauthor`


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/trunk/dvdauthor.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/lkqr8ljfvrwxpjgh393fkpwl6vdwd86a-dvdauthor-0.7.2.drv' failed with exit code 1;
last 14 log lines:
> Running phase: unpackPhase
> unpacking source archive /nix/store/y0mwysn7mzcg4nrrsajxlr1byw8b09ws-dvdauthor-0.7.2.tar.gz
> source root is dvdauthor
> setting SOURCE_DATE_EPOCH to timestamp 1483140372 of file "dvdauthor/doc/video_format.7"
> Running phase: patchPhase
> Running phase: autoreconfPhase
> autoreconf: export WARNINGS=
> autoreconf: Entering directory '.'
> autoreconf: configure.ac: not using Gettext
> autoreconf: running: aclocal --force
> You must have libxml2 (>= 2.6.0) installed
> autom4te: error: /nix/store/iv9c9j00j8ffg7j1ph8h72r1clzhlpzr-gnum4-1.4.19/bin/m4 failed with exit status: 1
> aclocal: error: /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autom4te failed with exit status: 1
> autoreconf: error: aclocal failed with exit status: 1
For full logs, run:
  nix log /nix/store/lkqr8ljfvrwxpjgh393fkpwl6vdwd86a-dvdauthor-0.7.2.drv
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/home/colin/dev/nixpkgs`

### Notify maintainers

dvdauthor has no `meta.maintainers`.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418548
