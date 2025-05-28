From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libqalculate: add wayland support with dependent gnuplot
Date: Wed, 28 May 2025 16:49:50 +0000
Message-ID: <411795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411795
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Currently `libqalc`, which is used by both `qalculate-qt` and `qalculate-gtk`, uses the `gnuplot` package for plotting, but this doesn't support wayland which is becoming the default. Can, or should the version of `gnuplot` used by `libqalc` now be changed to use `gnuplot_qt` to support wayland ?

### Steps to reproduce

On wayland:
```bash
nix-shell -p libqalculate
qalc
> plot(x^2)
```
Results in nothing displayed as the `gnuplot` version doesn't support the qt terminal type and is detected as unknown.


### Expected behaviour

For gnuplot to detect and use the qt terminal type to open a window and display the plot.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers

@doronbehar @alyaeanyx 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411795
