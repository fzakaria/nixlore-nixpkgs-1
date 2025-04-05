From: "alastortenebris" <alastortenebris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sigil: Could not find the Qt platform plugin
Date: Sat, 05 Apr 2025 01:25:59 +0000
Message-ID: <396173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396173
X-GitHub-Login: alastortenebris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Sigil cannot find the platform plugin and renders incorrectly (no icons, etc).

### Steps to reproduce

Install Sigil.
Run Sigil.

### Expected behaviour

Sigil finds the qpa plugin.

### Screenshots

_No response_

### Relevant log output

```console
Warning: Could not find the Qt platform plugin "wayland" in ""
Debug: initial state based on palette itself with our test is_dark:  true
Warning: Could not find any platform plugin
```

### Additional context

_No response_

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-108.bazzite.fc41.x86_64, Bazzite, 41.20250331.0 (Kinoite), Stable (F41.20250331)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/422l3k4bzdy5k6jx0j84f9yvrp6a8k16-nixpkgs/nixpkgs`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/396173
