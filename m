From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: Missing graphviz runtime dependency
Date: Fri, 25 Apr 2025 20:52:51 +0000
Message-ID: <401880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401880
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When opening the dependency graph `Tools > Dependency Graph`, a warning dialog appears:
> Graphviz couldn't be found on your system. [Read more about it here.](https://www.freecad.org/wiki/Std_DependencyGraph)
> Do you want to specify its installation path if it's already installed?

### Steps to reproduce

Open graphviz, open any document (one of the examples).
Click Tools > Dependency Graph

### Expected behaviour

Instead of a warning dialog, the dependency graph as an image is shown

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Answering "yes" to `Do you want to specify its installation path if it's already installed?` and pointing it to a graphviz nix store path is a workaround.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250424.5630cf1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/home/user/.config/nix/inputs/nixpkgs`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/401880
