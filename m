From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope: doesn't work with prism
Date: Tue, 01 Apr 2025 20:55:07 +0000
Message-ID: <395288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

trying to launch a minecraft instance with prism launcher through gamescope will yield an empty gamescope window or minecraft window without glx/with a glfw error

tested beta 1.7.3 and 1.21.5 and each yield different outputs in console log and behaviours

### Steps to reproduce

- make instances for beta 1.7.3 and 1.21.5 respectively (or probably any version)
- edit your instances and head to the "settings" category, then "custom commands" tab
- enable custom commands and use a wrapper `gamescope --`
- try to launch your edited instances and see breakage

### Expected behaviour

to be able to use gamescope with minecraft without it complaining

### Screenshots

with latest version (1.21.5) of minecraft:

![Image](https://github.com/user-attachments/assets/d6cc702b-d18f-494f-9519-51e7fcf3468f)

with beta 1.7.3:

![Image](https://github.com/user-attachments/assets/35fdff26-e3a2-4ca4-9e20-cd678834ea42)

### Relevant log output

```console

```

### Additional context

while trying beta 1.7.3 with gamescope, minecraft (liblwjgl64 specifically) complains in the console log that it cannot find libXxf86vm.so.1. this does not happen when launching without gamescope

1.21.5 also works fine without gamescope

prism launcher is installed with system packages as is, gamescope is enabled with programs.gamescope.enable

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/395288
