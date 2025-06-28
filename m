From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quickshell: fails to launch on aarch64-linux
Date: Sat, 28 Jun 2025 04:03:43 +0000
Message-ID: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Package is not marked as broken on aarch64-linux, but when I attempt to run it under fish shell, I get:
```
exec: failed to execute process: '/run/current-system/sw/bin/quickshell' the file could not be run by the operating system.
exec: Maybe the interpreter directive (#! line) is broken?
```

### Steps to reproduce

1. Add package to environment.systemPackages or whereever you get your packages.
2. Attempt to run.

### Expected behaviour

Runs, or throws an error about required system architecture during Nix build.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm attempting to build a handheld PC with a custom desktop environment based on a Raspberry Pi, so I would _adore_ if it's possible to make this build and run on aarch64.

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.804745.7284e2decc98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05.5287.759537f06e69"`
 - nixpkgs: `/nix/store/scn5yw0c9j85yhmibkhscj43cqap3k47-nzmhw85kjmmw8h9a9jv5vw5pgcnnqwqm-source`
```
(I know it says 25.05, I have an overlay for unstable packages.)

### Notify maintainers


@outfoxxed 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/420685
