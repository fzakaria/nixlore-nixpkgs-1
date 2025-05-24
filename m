From: "rastarr" <rastarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clipgrab: segmentation fault
Date: Sat, 24 May 2025 03:23:18 +0000
Message-ID: <410391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410391
X-GitHub-Login: rastarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Clipgrab used to work just fine but now seg faults with this error -

`QObject::connect: signal not found in QTreeView
Use of deprecated not thread-safe setter, use setUrlRequestInterceptor instead.
zsh: segmentation fault (core dumped)  clipgrab`

I had a friend also test with the same error message

Any chance a maintainer could investigate?
Thank you so much

### Steps to reproduce

install latest clipgrab package

### Expected behaviour

i'd expect no seg fault and the program to download a video

### Screenshots

_No response_

### Relevant log output

```console
QObject::connect: signal not found in QTreeView
Use of deprecated not thread-safe setter, use setUrlRequestInterceptor instead.
zsh: segmentation fault (core dumped)  clipgrab
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers


@infinisil

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410391
